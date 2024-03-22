From: "ipoupaille" <ipoupaille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rtl8814au does not compile with kernel 6.8
Date: Fri, 22 Mar 2024 06:54:19 +0000
Message-ID: <297530.c2014467307@nixpkgs.nixlore.dev>
In-Reply-To: <297530@nixpkgs.nixlore.dev>
References: <297530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297530#issuecomment-2014467307
X-GitHub-Login: ipoupaille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It look like.

For those who don't want to wait for it, I wrote this in my configuration:
```nix
  nixpkgs.overlays = [
    (self: super: {
      linuxPackages_6_8 = super.linuxPackages_6_8.extend (lpself: lpsuper: {
        rtl8814au = super.linuxPackages_6_8.rtl8814au.overrideAttrs (oldAttrs: {
          version = "${config.boot.kernelPackages.kernel.version}-unstable-2024-03-19";

          src = pkgs.fetchFromGitHub {
            owner = "morrownr";
            repo = "8814au";
            rev = "d7945c1e0244c83cbbad4da331648246f12eaee9";
            hash = "sha256-idjHlvyFpQgLGfNAPpZKRnLdXnAogUW3qGHC1WzGVmA=";
          };
        });
      });
    })
  ];
```
