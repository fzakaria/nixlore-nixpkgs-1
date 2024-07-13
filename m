From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] koboldcpp: use python3, fix cuda linkage, patch out unused flags, streamline callPackage args
Date: Sat, 13 Jul 2024 12:11:09 +0000
Message-ID: <325540.rc1676816433@nixpkgs.nixlore.dev>
In-Reply-To: <325540.rc1676560445@nixpkgs.nixlore.dev>
References: <325540@nixpkgs.nixlore.dev> <325540.rc1676560445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325540#discussion_r1676816433
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
> @@ -28,38 +29,48 @@
> [...]
>    # For ARM here: https://gcc.gnu.org/onlinedocs/gcc/ARM-Options.html
>    # If you set "march" to "native", specify "mtune" as well; otherwise, it will be set to "generic". (credit to: https://lemire.me/blog/2018/07/25/it-is-more-complicated-than-i-thought-mtune-march-in-gcc/)
> -  # For example, if you have an AMD Ryzen CPU, you will set "march" to "x86-64" and "mtune" to "znver2"
>    march ? "",
> +  # Apple Silicon Chips (M1, M2, M3 and so on DO NOT use mtune)
> +  # For example, if you have an AMD Ryzen CPU, you will set "mtune" to "znver2"
>    mtune ? "",
> +  mcpu ? "",

That's a good point, thanks for bringing this up. I guess it's more appropriate to let users "merge/append" `march`, `mtune`, and `mcpu` to `env` themselves. I was mainly introducing these options because they were easier from a users POV, but since other AI packages already have this convention, it would be nice on my part to follow it too.
