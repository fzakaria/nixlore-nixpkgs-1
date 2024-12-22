From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] carburetor: init at 5.0.0
Date: Sun, 22 Dec 2024 17:41:59 +0000
Message-ID: <309642.rc1895006150@nixpkgs.nixlore.dev>
In-Reply-To: <309642.rc1895001662@nixpkgs.nixlore.dev>
References: <309642@nixpkgs.nixlore.dev> <309642.rc1895001662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309642#discussion_r1895006150
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tractor/package.nix b/pkgs/by-name/tr/tractor/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +
> +  postInstall = ''
> +    mkdir -p "$out/share/glib-2.0/schemas"
> +    cp "$src/src/tractor/tractor.gschema.xml" "$out/share/glib-2.0/schemas"
> +
> +    substituteInPlace "$out/share/glib-2.0/schemas/tractor.gschema.xml" --replace-fail '/usr/bin/obfs4proxy' '${obfs4}/bin/lyrebird'
> +    substituteInPlace "$out/share/glib-2.0/schemas/tractor.gschema.xml" --replace-fail '/usr/bin/snowflake-client' '${snowflake}/bin/client'
> +    substituteInPlace "$out/share/glib-2.0/schemas/tractor.gschema.xml" --replace-fail '/usr/bin/conjure-client' 'none'

Though cannot test it because

```
Dec 22 18:38:59.000 [notice] Managed proxy "/nix/store/f3k3jx8nfnkqjdb022rgq2cy0yx1yzpi-tor-browser-14.0.3/
share/tor-browser/TorBrowser/Tor/PluggableTransports/conjure-client": retrying conjure registration, station is
under high load.
```
