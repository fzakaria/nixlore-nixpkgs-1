From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: bind-9.18.25 (nixpkgs/master)
Date: Sun, 24 Mar 2024 02:04:20 +0000
Message-ID: <298475.c2016664752@nixpkgs.nixlore.dev>
In-Reply-To: <298475@nixpkgs.nixlore.dev>
References: <298475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298475#issuecomment-2016664752
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

made the temporary workaround with previous version:
```
  nixpkgs.overlays = [ 
    (
      final: prev: { 
        bind = prev.bind.overrideAttrs (_: rec { 
          pname = "bind";
          version = "9.18.24";
          src = prev.fetchurl {
            url = "https://downloads.isc.org/isc/bind9/${version}/${pname}-${version}.tar.xz";
            hash = "sha256-cJ1zAjyRFd2tO6tltsjHmlkBltDRFPXQyiUz29Ut32Y=";
          };
        });
      }
    )
  ];
```
