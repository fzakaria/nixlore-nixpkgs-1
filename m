From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darktable: missing map view
Date: Mon, 28 Apr 2025 17:16:12 +0000
Message-ID: <402543.c2835939970@nixpkgs.nixlore.dev>
In-Reply-To: <402543@nixpkgs.nixlore.dev>
References: <402543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402543#issuecomment-2835939970
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at `$(nix-build -A osm-gps-map.dev)/lib/pkgconfig/osmgpsmap-1.0.pc`, it should indeed be propagated, or `pkg-config` will not be able to find it when building dependents that do not have it on `PKG_CONFIG_PATH`:

```
Requires: gtk+-3.0 libsoup-2.4
```
