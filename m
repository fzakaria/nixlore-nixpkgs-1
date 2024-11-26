From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash-env-json: fix path issue
Date: Tue, 26 Nov 2024 13:45:38 +0000
Message-ID: <358950.c2500845186@nixpkgs.nixlore.dev>
In-Reply-To: <358950@nixpkgs.nixlore.dev>
References: <358950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358950#issuecomment-2500845186
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Aleksanaa Thank you for your explanation.

The main concern for us is, that if the `bash-env-json` maintainer adds another dependency to the script it will also have to be added to the derivation along with the update and it's worse than just simply changing the version number and hash in the derivation.

I didn't know about resholve and it sounds great except for the fact that it uses python2, but I think it won't exactly solve the issue because it still requires changes to `inputs` and package call parameters if new dependencies are introduced.

*Also resholve failed with `if ! source "$_path" >/dev/null 2>&4; then` `Can't resolve dynamic argument in 'source'` on `bash-env-json` so it's out of the question if this error is not a result of my incompetency with resholve*
here is what I tested it with:
```nix 
{
  resholve,
  bash,
  lib,
  fetchFromGitHub,
  coreutils,
  gnused,
  jq,
  nix-update-script,
}:

resholve.mkDerivation rec {
  pname = "bash-env-json";
  version = "0.9.2";

  src = fetchFromGitHub {
    owner = "tesujimath";
    repo = "bash-env-json";
    rev = version;
    hash = "sha256-EYro4pMILnQFpXpFjdzSDuudhqC2EvysYMUmIOvesgo=";
  };

  installPhase = ''
    runHook preInstall

    install -Dm755 bash-env-json -t $out/bin

    runHook postInstall
  '';

  solutions = {
    default = {
      scripts = [ "bin/bash-env-json" ];
      interpreter = lib.getExe bash;
      inputs = [
        coreutils
        gnused
        jq
      ];
    };
  };

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "Export Bash environment as JSON for import into modern shells like Elvish and Nushell";
    homepage = "https://github.com/tesujimath/bash-env-json";
    mainProgram = "bash-env-json";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ jaredmontoya ];
    platforms = lib.platforms.all;
  };
}
```
But as the docs say:
> Fair warning: resholve does not aspire to resolving all valid Shell scripts. It depends on the OSH/Oil parser, which aims to support most (but not all) Bash. resholve aims to be a ~90% sort of solution.`

so it's expected.

I think I will just have to check a small section of the source code for new required dependencies before updating the package and add appropriate substituteInPlace which is not a big deal.
