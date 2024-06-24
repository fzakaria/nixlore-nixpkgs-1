From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-startupitem: add `prependExtraArgs` and `appendExtraArgs`
Date: Mon, 24 Jun 2024 12:18:31 +0000
Message-ID: <284161.rc1650936474@nixpkgs.nixlore.dev>
In-Reply-To: <284161.rc1650916609@nixpkgs.nixlore.dev>
References: <284161@nixpkgs.nixlore.dev> <284161.rc1650916609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284161#discussion_r1650936474
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/make-startupitem/default.nix b/pkgs/build-support/make-startupitem/default.nix
> @@ -8,6 +8,8 @@
>  , after ? null
>  , condition ? null
>  , phase ? "2"
> +, prependExtraArgs ? []
> +, appendExtraArgs ? []

In the script below it only calls `sed` if the list is non-empty. If I set it to `null` by default then I'd have to check for `null` and `[]` to keep the same functionality. It should still work, but it would insert some unnecessary spaces into the `.desktop` file.
