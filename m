From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rygel: make gtk support optional
Date: Fri, 15 Nov 2024 08:29:37 +0000
Message-ID: <355937.rc1843375378@nixpkgs.nixlore.dev>
In-Reply-To: <355937.patch.eea7e3a90dc9@nixpkgs.nixlore.dev>
References: <355937@nixpkgs.nixlore.dev> <355937.patch.eea7e3a90dc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355937#discussion_r1843375378
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ry/rygel/package.nix b/pkgs/by-name/ry/rygel/package.nix
> @@ -67,13 +69,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      libmediaart
>      sqlite
>      systemd
>      tinysparql
>      shared-mime-info
> -  ] ++ (with gst_all_1; [
> +  ]
> +  ++ lib.optional withGtk gtk3

Please use the following, `optional` is confusing to people and not extensible:

```suggestion
  ++ lib.optionals withGtk [ gtk3 ]
```
