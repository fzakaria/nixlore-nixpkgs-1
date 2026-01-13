From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] linuxPackages: use pname and version instead of name
Date: Tue, 13 Jan 2026 21:30:35 +0000
Message-ID: <365953.rc2688186954@nixpkgs.nixlore.dev>
In-Reply-To: <365953.patch.6e0d9cff6555@nixpkgs.nixlore.dev>
References: <365953@nixpkgs.nixlore.dev> <365953.patch.6e0d9cff6555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365953#discussion_r2688186954
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rtl8189es/default.nix b/pkgs/os-specific/linux/rtl8189es/default.nix
> @@ -9,7 +9,8 @@
>  }:
>  
>  stdenv.mkDerivation rec {
> -  name = "rtl8189es-${kernel.version}-${version}";
> +  name = "${pname}-${kernel.version}-${version}";

```suggestion
  name = "${pname}-${version}-${kernel.version}";
```
