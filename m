From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] linuxPackages: use pname and version instead of name
Date: Tue, 13 Jan 2026 21:25:14 +0000
Message-ID: <365953.rc2688173066@nixpkgs.nixlore.dev>
In-Reply-To: <365953.patch.6af75ec62910@nixpkgs.nixlore.dev>
References: <365953@nixpkgs.nixlore.dev> <365953.patch.6af75ec62910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365953#discussion_r2688173066
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ena/default.nix b/pkgs/os-specific/linux/ena/default.nix
> @@ -8,16 +8,16 @@
> [...]
>  in
> -stdenv.mkDerivation {
> -  inherit version;
> -  name = "ena-${version}-${kernel.version}";
> +stdenv.mkDerivation (finalAttrs: {
> +  version = "2.16.0";
> +  pname = "ena";
> +  name = "${finalAttrs.version}-${finalAttrs.version}-${kernel.version}";

```suggestion
  name = "${finalAttrs.pname}-${finalAttrs.version}-${kernel.version}";
```
