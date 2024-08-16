From: "uzytkownik" <uzytkownik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: kicad-unstable
Date: Fri, 16 Aug 2024 02:38:44 +0000
Message-ID: <335003.c2292626160@nixpkgs.nixlore.dev>
In-Reply-To: <335003@nixpkgs.nixlore.dev>
References: <335003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335003#issuecomment-2292626160
X-GitHub-Login: uzytkownik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually the update might work but my WAR to build kicad-unstable might prevent it:

```
    (final: prev: {
      kicad-unstable = (prev.kicad-unstable.override {
        srcs = {
          kicadVersion = "2024-08-15";
          libVersion = "2024-08-15";
          symbols = pkgs.fetchFromGitLab {
            group = "kicad";
            owner = "libraries";
            repo = "kicad-symbols";
            rev = "6c4c693f7dce65185f4059795d60b784ac4c76a8";
            sha256 = "sha256-Auz4gZWKBYgTZ6YNMHM+K4Oi9h1rpjayFCR9xUgn1x4=";
          };
          templates = pkgs.fetchFromGitLab {
            group = "kicad";
            owner = "libraries";
            repo = "kicad-templates";
            rev = "b65257c57a6222d67db23a6d2b205600e3bf4c9a";
            sha256 = "sha256-6jNq2ZCeEDPwRGY1Av9crTu72rqYIom+EjDJPWbmLQ4=";
          };
          footprints = pkgs.fetchFromGitLab {
            group = "kicad";
            owner = "libraries";
            repo = "kicad-footprints";
            rev = "cbbd20409d6b3220b50edd5daefcae73290a88e1";
            sha256 = "sha256-ikbmXUGhGujxwq9JdoUZ30Isfw7oMSu5leGaaRZS/Q4=";
          };
          packages3d = pkgs.fetchFromGitLab {
            group = "kicad";
            owner = "libraries";
            repo = "kicad-packages3d";
            rev = "eef24e75adc1d7a09e987b00fee9967b29aedd2e";
            sha256 = "sha256-UVVggKKvHIkkiZdKTdvYW3tCC5nzSgtW5qB/MzZm0Q8=";
          };
        };
      }).overrideAttrs(finalAttrs: prevAttrs: {
        src = prevAttrs.base.overrideAttrs (finalAttr: prevAttrs: {
          version = builtins.substring 0 10 "6641183d0929e255f3c3f449ab2f5df078c83cb5";
          src = pkgs.fetchFromGitLab {
            group = "kicad";
            owner = "code";
            repo = "kicad";
            rev = "6641183d0929e255f3c3f449ab2f5df078c83cb5";
            sha256 = "sha256-YLSTOAIybyhbbjLyj2AZNOWiVV7sfctELiBx/SxrYz8=";
          };
          cmakeFlags = prevAttrs.cmakeFlags ++ [
            "-D Protobuf_DIR=${pkgs.protobuf}"
          ];
          buildInputs = prevAttrs.buildInputs ++ [pkgs.protobuf];
          nativeBuildInputs = prevAttrs.nativeBuildInputs ++ [pkgs.protobuf];
          doCheck = false;
          doInstallCheck = false;
        });
      });
    })
```
