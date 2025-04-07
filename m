From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] loadwatch: fix build
Date: Mon, 07 Apr 2025 13:14:22 +0000
Message-ID: <396704.rc2031218493@nixpkgs.nixlore.dev>
In-Reply-To: <396704.rc2030447428@nixpkgs.nixlore.dev>
References: <396704@nixpkgs.nixlore.dev> <396704.rc2030447428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396704#discussion_r2031218493
X-GitHub-Login: booxter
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

I don't know how to do this. The project git repo doesn't seem to explain. But AFAIU the maintainer of the git fork of the tool is the nix maintainer and is in CC here; @woffs. Perhaps he could pick these patches up, or clarify where to send them to.)
