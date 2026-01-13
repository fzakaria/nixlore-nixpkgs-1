From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] linuxPackages: use pname and version instead of name
Date: Tue, 13 Jan 2026 21:32:47 +0000
Message-ID: <365953.rc2688192434@nixpkgs.nixlore.dev>
In-Reply-To: <365953.patch.1642df1ce094@nixpkgs.nixlore.dev>
References: <365953@nixpkgs.nixlore.dev> <365953.patch.1642df1ce094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365953#discussion_r2688192434
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/shufflecake/default.nix b/pkgs/os-specific/linux/shufflecake/default.nix
> @@ -8,7 +8,7 @@
>    lvm2,
>  }:
>  stdenv.mkDerivation (finalAttrs: {
> -  name = "shufflecake";
> +  pname = "shufflecake";

```suggestion
  name = "${finalAttrs.pname}-${finalAttrs.version}-${kernel.version}";
  pname = "shufflecake";
```
