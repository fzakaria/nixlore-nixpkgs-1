From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/strings: init replaceString
Date: Fri, 30 May 2025 11:30:33 +0000
Message-ID: <411547.rc2115749710@nixpkgs.nixlore.dev>
In-Reply-To: <411547.rc2112255476@nixpkgs.nixlore.dev>
References: <411547@nixpkgs.nixlore.dev> <411547.rc2112255476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411547#discussion_r2115749710
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -332,6 +332,41 @@ rec {
> [...]
> +    `from`
> +    : The string to be replaced
> +
> +    `to`
> +    : The string to replace with
> +
> +    `s`
> +    : The original string where replacements will be made

I feel like the documentation is more important for the library user: they should know about how to use it, and not how it is implemented, I think the current description and parameters are clearer than something like "`replaceString` takes `from` and `to` and returns a function that takes `s` which will do the replacement".

Also many library functions have explicit parameter documentation, but implicit parameters in the implementation, for example https://github.com/NixOS/nixpkgs/blob/8753210c683c6d1f349148bcaafe79960ee68524/lib/strings.nix#L307-L333

I mostly did the implementation this way because I saw similar lib functions do the same, but I was assuming it's done for performance reasons too (which was previously confirmed, thanks!)
