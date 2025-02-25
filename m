From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: kulala-ls
Date: Tue, 25 Feb 2025 15:00:18 +0000
Message-ID: <347263.c2682280992@nixpkgs.nixlore.dev>
In-Reply-To: <347263@nixpkgs.nixlore.dev>
References: <347263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347263#issuecomment-2682280992
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've come up with a simple derivation for it:

pkgs/by-name/ku/kulala-ls.nix
```nix
{
  lib,
  fetchFromGitHub,
  buildNpmPackage,
}: buildNpmPackage rec {
  pname = "kulala-ls";
  version = "1.7.0";

  src = fetchFromGitHub {
    owner = "mistweaverco";
    repo = pname;
    rev = "v${version}";
    hash = "sha256-CEFOLsCpqbkFBDOyxA9+he/6DPv7+yR2s46rw4L8uP0=";
  };

  postPatch = ''
    cp ${./package-lock.json} package-lock.json
  '';

  npmDepsHash = "sha256-/6JZYsIYDJHS/8TOPjtR/SrRbzTbL43X0g/tPIn2YfQ=";

  meta = with lib; {
    description = "A minimal language server for HTTP syntax.";
    homepage = "https://github.com/mistweaverco/kulala-ls";
    license = licenses.mit;
    # TODO: add maintainer
    mainProgram = "kulala-ls";
    platforms = platforms.all;
  };
}
```
There's just one problem. When `npm run build` gets run, in a normal environment it **downloads and runs** `tree-sitter-cli`**. We should probably provide a link to `lib.getExe pkgs.tree-sitter` but I do not know how to integrate that into the build process...
