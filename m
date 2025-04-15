From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint-plugins: getPluginList helper
Date: Tue, 15 Apr 2025 11:44:23 +0000
Message-ID: <398815.rc2044336932@nixpkgs.nixlore.dev>
In-Reply-To: <398815.rc2044245005@nixpkgs.nixlore.dev>
References: <398815@nixpkgs.nixlore.dev> <398815.rc2044245005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398815#discussion_r2044336932
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dp/dprint/plugins/default.nix b/pkgs/by-name/dp/dprint/plugins/default.nix
> @@ -12,28 +16,26 @@ let
> [...]
> -      inherit
> -        hash
> -        url
> -        pname
> -        version
> -        ;
> -      name = "${pname}-${version}.wasm";
> +    stdenv.mkDerivation (finalAttrs: {

It might be just ignored in WASM plugins.

```console
> dprint --version
dprint 0.49.1

> dprint check --plugins 'https://plugins.dprint.dev/exec-0.5.1.json@malformed_hash_format'
Error resolving plugin https://plugins.dprint.dev/exec-0.5.1.json: Invalid checksum specified in configuration file. Check the plugin's release notes for what the expected checksum is.

The checksum did not match the expected checksum.

Actual: 492414e39dea4dccc07b4af796d2f4efdb89e84bae2bd4e1e924c0cc050855bf
Expected: malformed_hash_format

> dprint check --plugins 'https://plugins.dprint.dev/json-0.20.0.wasm@malformed_hash_format'
```
