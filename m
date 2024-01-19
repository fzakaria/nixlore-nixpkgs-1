From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netbox module won't evaluate in recent nixos-unstable
Date: Fri, 19 Jan 2024 01:55:20 +0000
Message-ID: <281680.c1899514132@nixpkgs.nixlore.dev>
In-Reply-To: <281680@nixpkgs.nixlore.dev>
References: <281680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281680#issuecomment-1899514132
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you're right, @mjm:
```console
❯ git bisect start upstream/master upstream/master~1000
❯ NIXPKGS_ALLOW_UNFREE=1 git bisect run nix-build -E '(import ./.{}).citrix_workspace.override { extraCerts = [ (builtins.toString (builtins.fetchurl { url = "https://cacerts.digicert.com/ThawteTLSRSACAG1.crt.pem"; sha256 = "01cgvi99hxvw9gifdy9apqp3fm2rr8fzbpspvm54qs6pgjmjlicz"; })) ]; }'
[…]
99159b6f7ed2f73baafe07e12cb96b6dd1d18194 is the first bad commit
commit 99159b6f7ed2f73baafe07e12cb96b6dd1d18194
Author: Sandro Jäckel <sandro.jaeckel@gmail.com>
Date:   Sat Dec 9 03:33:38 2023 +0100

    top-level: use callPackages where inheriting packages
    
    otherwise they cannot be overwritten

 pkgs/top-level/all-packages.nix | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)
bisect found first bad commit
```
That commit changes `callPackage` to `callPackages` for a bunch of packages, including citrix_workspace and netbox.
