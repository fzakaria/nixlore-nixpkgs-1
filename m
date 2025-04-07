From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] loadwatch: fix build
Date: Mon, 07 Apr 2025 04:48:06 +0000
Message-ID: <396704.rc2030447428@nixpkgs.nixlore.dev>
In-Reply-To: <396704.patch.7daee97ab78e@nixpkgs.nixlore.dev>
References: <396704@nixpkgs.nixlore.dev> <396704.patch.7daee97ab78e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396704#discussion_r2030447428
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/loadwatch/package.nix b/pkgs/by-name/lo/loadwatch/package.nix
> @@ -2,27 +2,40 @@
> [...]
>      rev = "6d2544c0caaa8a64bbafc3f851e06b8056c30e6e";
>    };
> 
> +  patches = [
> +    # autoheader fails when template is not defined
> +    ./missing-kstat-template-autoheader.patch
> +    # implicit <string.h> not allowed in c99 mode
> +    ./fix-c99-failure.patch

Is those patches submitted upstream ?
