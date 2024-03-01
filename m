From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: live555
Date: Fri, 01 Mar 2024 21:59:18 +0000
Message-ID: <280885.c1973984750@nixpkgs.nixlore.dev>
In-Reply-To: <280885@nixpkgs.nixlore.dev>
References: <280885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280885#issuecomment-1973984750
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

but this works fine
```
  nixpkgs = {
    overlays = [
      (final: prev: {
        live555 = prev.live555.overrideAttrs rec {
          version = "2024.02.23";
          src = prev.fetchurl {
            url = "https://github.com/museoa/live555-backups/raw/tarballs/live.${version}.tar.gz";
            sha256 = "sha256-85JWXfsPAvocX5PiKXw9Xkd4zm2akzxMeETsZ3xm2wg=";
          };
        };
      })
    ];
  };
```
I'll check libvlc-3.0.20
