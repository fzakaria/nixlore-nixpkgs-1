From: "Zirconium419122" <Zirconium419122@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastchess: init at 1.4.0-alpha
Date: Fri, 20 Jun 2025 07:48:50 +0000
Message-ID: <418338.c2990162402@nixpkgs.nixlore.dev>
In-Reply-To: <418338@nixpkgs.nixlore.dev>
References: <418338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418338#issuecomment-2990162402
X-GitHub-Login: Zirconium419122
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this look ok?
```nix
{
  lib,
  stdenv,
  fetchFromGitHub,
  lowdown,
  nix-update-script,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "fastchess";
  version = "1.4.0-alpha";

  src = fetchFromGitHub {
    owner = "Disservin";
    repo = "fastchess";
    tag = "v${finalAttrs.version}";
    hash = "sha256-fzNpanfeXk7eKftzcs5MIaDBvzumaMQIhhQ8IDFjwPQ=";
  };

  buildInputs = [
    lowdown
  ];

  postPatch = ''
    substituteInPlace app/Makefile \
      --replace "-march=native" "-march=x86-64"
  '';

  makeFlags = [
    "PREFIX=${placeholder "out"}"
  ];

  passthru = {
    updateScript = nix-update-script { };
  };

  meta = {
    description = "Versatile command-line tool designed for running chess engine tournaments";
    homepage = "https://github.com/Disservin/fastchess";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ Zirconium419122 ];
    platforms = lib.platforms.linux;
    mainProgram = "fastchess";
  };
})
```
