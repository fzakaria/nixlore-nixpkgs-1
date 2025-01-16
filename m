From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bindiff: 8-unstable-2024-11-11, binexport: 12-unstable-2024-11-01
Date: Thu, 16 Jan 2025 21:06:00 +0000
Message-ID: <355232.rc1919195204@nixpkgs.nixlore.dev>
In-Reply-To: <355232.patch.4e485924299f@nixpkgs.nixlore.dev>
References: <355232@nixpkgs.nixlore.dev> <355232.patch.4e485924299f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355232#discussion_r1919195204
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bindiff/package.nix b/pkgs/by-name/bi/bindiff/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +      mv $out/bindiff-prefix/bindiff{,_config_setup} $out/bin
> +    ''
> +    + lib.optionalString enableIDA ''
> +      mkdir -p $out/lib
> +      mv $out/bindiff-prefix/bindiff*_ida*${sharedLibrary} $out/lib
> +    ''
> +    + ''
> +      rmdir $out/bindiff-prefix

This fails on darwin:

```
rmdir: failed to remove '/nix/store/vgac29rqh53yrxz6jagvnx3qs7y61yah-bindiff-8-unstable-2024-11-11/bindiff-prefix': Directory not empty
```

Edit:

The lines before that might be relevant:

```
-- Install configuration: "Release"
-- Installing: /nix/store/vgac29rqh53yrxz6jagvnx3qs7y61yah-bindiff-8-unstable-2024-11-11/bindiff-prefix/bindiff
-- Installing: /nix/store/vgac29rqh53yrxz6jagvnx3qs7y61yah-bindiff-8-unstable-2024-11-11/bindiff-prefix/bindiff_config_setup
-- Installing: /nix/store/vgac29rqh53yrxz6jagvnx3qs7y61yah-bindiff-8-unstable-2024-11-11/bindiff-prefix/bindiff_launcher_macos
```
