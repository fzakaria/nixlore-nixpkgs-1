From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.strings: add `trim`
Date: Thu, 25 Jul 2024 22:46:41 +0000
Message-ID: <315411.rc1692235234@nixpkgs.nixlore.dev>
In-Reply-To: <315411.rc1692202381@nixpkgs.nixlore.dev>
References: <315411@nixpkgs.nixlore.dev> <315411.rc1692202381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315411#discussion_r1692235234
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -157,6 +157,70 @@ rec {
> [...]
> +  trimWith =
> +    {
> +      # Trim leading whitespace
> +      start ? false,
> +      # Trim trailing whitespace
> +      end ? false,
> +      # Forward compatibility
> +      ...

Perhaps this one: https://github.com/NixOS/nixpkgs/blob/7af9a82b766258e9cd53e7d1097fe5c748f78672/lib/fileset/default.nix#L799-L804

In that case at least, the difference is that the attributes are provided by the library (and new ones may be added over time), while the user provides the function to handle them. There's something super naughty there to guarantee that the user doesn't forget the `...` in their function: https://github.com/NixOS/nixpkgs/blob/88733d6c42306ab5d094cccdaa8d7f9c90ea63b5/lib/fileset/internal.nix#L835-L837

:laughing:
