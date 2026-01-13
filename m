From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] linuxPackages: use pname and version instead of name
Date: Tue, 13 Jan 2026 21:30:47 +0000
Message-ID: <365953.rc2688187378@nixpkgs.nixlore.dev>
In-Reply-To: <365953.patch.acd223ce2368@nixpkgs.nixlore.dev>
References: <365953@nixpkgs.nixlore.dev> <365953.patch.acd223ce2368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365953#discussion_r2688187378
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rtl8189fs/default.nix b/pkgs/os-specific/linux/rtl8189fs/default.nix
> @@ -7,7 +7,8 @@
>  
>  # rtl8189fs is a branch of the rtl8189es driver
>  rtl8189es.overrideAttrs (drv: rec {
> -  name = "rtl8189fs-${kernel.version}-${version}";
> +  name = "${pname}-${kernel.version}-${version}";

```suggestion
  name = "${pname}-${version}-${kernel.version}";
```
