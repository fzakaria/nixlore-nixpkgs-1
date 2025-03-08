From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] artanis: init at 1.2.2
Date: Sat, 08 Mar 2025 21:22:35 +0000
Message-ID: <388124.c2708492285@nixpkgs.nixlore.dev>
In-Reply-To: <388124@nixpkgs.nixlore.dev>
References: <388124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388124#issuecomment-2708492285
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ethancedwards8 manage to start the compilation with this derivation:
```nix
{
  lib,
  stdenv,
  fetchFromGitLab,
  guile,
  pkg-config,
  autoreconfHook
}:

stdenv.mkDerivation rec {
  pname = "artanis";
  version = "1.2.2";

  src = fetchFromGitLab {
    owner = "hardenedlinux";
    repo = "artanis";
    tag = "v${version}";
    hash = "sha256-exCnQ0YDjRmG4hptwHI++2DLyfivl2JcxvL/xY3E6kw=";
  };

  strictDeps = true;

  nativeBuildInputs = [
    autoreconfHook
    guile
    pkg-config
  ];

  buildInputs = [ guile ];

  doCheck = true;

  postInstall = ''
    tree .
  '';

  meta = {
    description = "Fast monolithic Scheme web framework";
    homepage = "https://artanis.dev/";
    downloadPage = "https://gitlab.com/hardenedlinux/artanis";
    license = with lib.licenses; [ gpl3Plus lgpl3Plus];
    maintainers = with lib.maintainers; [ ethancedwards8 ];
    platforms = lib.platforms.all;
  };
}

```
However i'm stuck @ `configure: error: required guile module not found: (curl)`
