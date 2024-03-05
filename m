From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Refactor flashprog
Date: Tue, 05 Mar 2024 20:27:55 +0000
Message-ID: <291897.rc1513464633@nixpkgs.nixlore.dev>
In-Reply-To: <291897.patch.306fe56f63d8@nixpkgs.nixlore.dev>
References: <291897@nixpkgs.nixlore.dev> <291897.patch.306fe56f63d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291897#discussion_r1513464633
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flashprog/package.nix b/pkgs/by-name/fl/flashprog/package.nix
> @@ -2,12 +2,14 @@
> [...]
> +, libgpiod
>  , libjaylink
>  , libusb1
>  , pciutils
>  , pkg-config
>  , stdenv
> +, with_jlink ? true
> +, with_gpio ? true

Why do we need those options? You didn't provide a justification for them in the thread.

```suggestion
, withJlink ? true
, withGpio ? stdenv.isLinux
```
also we use camleCase
