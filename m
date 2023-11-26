From: "rhododendrox" <rhododendrox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_mpv_0.36.0_=E2=86=92_0.37.0?=
Date: Sun, 26 Nov 2023 13:11:30 +0000
Message-ID: <270002.c1826781076@nixpkgs.nixlore.dev>
In-Reply-To: <270002@nixpkgs.nixlore.dev>
References: <270002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270002#issuecomment-1826781076
X-GitHub-Login: rhododendrox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case someone doesn't want to wait for the official update here's the overlay I'm currently using to build mpv 0.37.0.

```nix
final: prev:

{

  mpv-unwrapped =
    let
      newLibplacebo = prev.pkgs.libplacebo.overrideAttrs (oa: rec {
          version = "6.338.1";

          src = prev.pkgs.fetchFromGitLab {
            domain = "code.videolan.org";
            owner = "videolan";
            repo = oa.pname;
            rev = "v${version}";
            hash = "sha256-NZmwR3+lIC2PF+k+kqCjoMYkMM/PKOJmDwAq7t6YONY=";
          };

          buildInputs = oa.buildInputs ++ [ prev.pkgs.xxHash ];
      });
    in
      (prev.mpv-unwrapped.override { libplacebo = newLibplacebo; }).overrideAttrs (oa: rec {
        version = "0.37.0";

        src = prev.pkgs.fetchFromGitHub {
          owner = "mpv-player";
          repo = "mpv";
          rev = "v${version}";
          hash = "sha256-izAz9Iiam7tJAWIQkmn2cKOfoaog8oPKq4sOUtp1nvU=";
        };
      });

}
```
