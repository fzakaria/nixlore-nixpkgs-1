From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] linuxPackages: use pname and version instead of name
Date: Tue, 13 Jan 2026 21:30:13 +0000
Message-ID: <365953.rc2688186089@nixpkgs.nixlore.dev>
In-Reply-To: <365953.patch.e12d7f984b22@nixpkgs.nixlore.dev>
References: <365953@nixpkgs.nixlore.dev> <365953.patch.e12d7f984b22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365953#discussion_r2688186089
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/r8168/default.nix b/pkgs/os-specific/linux/r8168/default.nix
> @@ -11,7 +11,8 @@ let
>  
>  in
>  stdenv.mkDerivation rec {
> -  name = "r8168-${kernel.version}-${version}";
> +  name = "${pname}-${kernel.version}-${version}";

Maybe for consistency?

```suggestion
  name = "${pname}-${version}-${kernel.version}";
```
