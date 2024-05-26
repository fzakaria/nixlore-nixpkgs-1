From: "id-ekaagr" <id-ekaagr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_dot-cursor:_Red_dot_cursor_for_everything_on_wi?= =?utf-8?q?ndows_and_linux,_desig=E2=80=A6?=
Date: Sun, 26 May 2024 05:47:00 +0000
Message-ID: <314556.c2132075002@nixpkgs.nixlore.dev>
In-Reply-To: <314556@nixpkgs.nixlore.dev>
References: <314556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314556#issuecomment-2132075002
X-GitHub-Login: id-ekaagr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @luftmensch-luftmensch 

Will this qualify:

```
{ lib
, stdenvNoCC
, fetchFromGitHub
}:

stdenvNoCC.mkDerivation rec {
  pname = "dot-cursor";
  version = "1.4";

  src = fetchFromGitHub {
    owner = "id-ekaagr";
    repo = "dot-cursor";
    rev = "v${version}";
    sha256 = "VPMt5zuKCyP4b0NosuO+pq0Cvjl9+95vX+NUTazK9Sw=";
  };

  installPhase = ''
    install -dm 0755 $out/share/icons
    cp -pr dot-* $out/share/icons/
  '';

  meta = {
    description = "Red dot cursor for everything on windows and linux, designed for simplicity and focus.";
    homepage = "https://github.com/id-ekaagr/dot-cursor";
    license = lib.licenses.gpl3;
    platforms = lib.platforms.linux;
    maintainers = with lib.maintainers; [
      id-ekaagr
    ];
  };
}
```

I took ideas from: https://github.com/NixOS/nixpkgs/blob/nixos-23.11/pkgs/data/icons/bibata-cursors/default.nix

This commit https://github.com/NixOS/nixpkgs/pull/314556/commits/323a0f0aa958803751864b65a4f3e0ec4dc64404 addresses all the mentioned issues.

Thanks,
Ekaagr
