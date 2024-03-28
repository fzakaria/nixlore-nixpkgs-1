From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ctagsWrapped: rewrite to use callPackage injection and be a derivation
Date: Thu, 28 Mar 2024 14:23:25 +0000
Message-ID: <299245.rc1543070086@nixpkgs.nixlore.dev>
In-Reply-To: <299245.rc1542222910@nixpkgs.nixlore.dev>
References: <299245@nixpkgs.nixlore.dev> <299245.rc1542222910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299245#discussion_r1543070086
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/texinfo/common.nix b/pkgs/development/tools/misc/texinfo/common.nix
> @@ -14,9 +14,19 @@
> [...]
> -in
>  
> -with lib;
> +  inherit (lib)
> +    getDev
> +    getLib
> +    licenses
> +    maintainers

This is just my opinion: Code is to be read by people, because its purpose is to communicate intent, and that will inevitably require crafting (at least some of) it by hand. Based on that I'd recommend to not exclusively rely on tools, and to not despair over discussion.

I think the main reason why a huge system like Nixpkgs appears intractable is because it's often like an empty museum. People have to bring it to life by becoming intimate with the code and what it's for and what it means. That takes time and effort. We can only have future generations of contributors taking ownership if that effort is reasonable, that's why I care so much about readability. I'd rather put in the work now than betting on others to not start reinventing the wheel next year because it seems too hard to pick up where someone else left off.


That said, this one instance is fine. Let's continue merging.
