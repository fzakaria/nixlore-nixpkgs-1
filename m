From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] emacs: teach elisp builders the finalAttrs pattern
Date: Sun, 28 Jul 2024 13:00:20 +0000
Message-ID: <330589.rc1694242787@nixpkgs.nixlore.dev>
In-Reply-To: <330589.patch.bdd773414192@nixpkgs.nixlore.dev>
References: <330589@nixpkgs.nixlore.dev> <330589.patch.bdd773414192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330589#discussion_r1694242787
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/melpa.nix b/pkgs/applications/editors/emacs/build-support/melpa.nix
> @@ -62,17 +64,17 @@ in
> [...]
>      Default: a minimally functional recipe
>    */
> -, recipe ? (writeText "${pname}-recipe" ''
> -    (${ename} :fetcher git :url ""
> -              ${lib.optionalString (files != null) ":files ${files}"})
> +, recipe ? (writeText "${finalAttrs.pname}-recipe" ''
> +    (${finalAttrs.ename} :fetcher git :url ""
> +              ${lib.optionalString (finalAttrs.files or null != null) ":files ${finalAttrs.files}"})

One must not attempt to determine the existence of an attribute in `finalAttrs`, as this will lead to infinite recursion when evaluated.

The CI is right about the arguments `files` being unused. We need to pass `file` down the base build helper to ensure its existence, and then we can access it from `finalAttrs`.
