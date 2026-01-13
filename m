From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] linuxPackages: use pname and version instead of name
Date: Tue, 13 Jan 2026 21:31:34 +0000
Message-ID: <365953.rc2688189231@nixpkgs.nixlore.dev>
In-Reply-To: <365953.patch.41475715c1d0@nixpkgs.nixlore.dev>
References: <365953@nixpkgs.nixlore.dev> <365953.patch.41475715c1d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365953#discussion_r2688189231
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sheep-net/default.nix b/pkgs/os-specific/linux/sheep-net/default.nix
> @@ -6,7 +6,7 @@
>    lib,
>  }:
>  stdenv.mkDerivation (finalAttrs: {
> -  name = "sheep_net";
> +  pname = "sheep_net";

```suggestion
  name = "${finalAttrs.pname}-${finalAttrs.version}-${kernel.version}";
  pname = "sheep_net";
```
