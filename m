From: "aitap" <aitap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.CNEr: fix build
Date: Tue, 24 Jun 2025 13:18:15 +0000
Message-ID: <411384.rc2163983393@nixpkgs.nixlore.dev>
In-Reply-To: <411384.patch.f8f795a89dca@nixpkgs.nixlore.dev>
References: <411384@nixpkgs.nixlore.dev> <411384.patch.f8f795a89dca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411384#discussion_r2163983393
X-GitHub-Login: aitap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/patches/CNEr.patch b/pkgs/development/r-modules/patches/CNEr.patch
> @@ -0,0 +1,48 @@
> [...]
> +  * pointers to pointers to elements.  Free should take a simple
> +@@ -356,7 +356,7 @@ while ((el = slPopHead(&oldList)) != NULL)
> +     {
> +     if ((newList == NULL) || (compare(&newList, &el) != 0))
> +         slAddHead(&newList, el);
> +-    else if (free != NULL)
> ++    else if (freeFunc != NULL)
> +         free(el);

Since the comment says
> Free should take a simple pointer to dispose of duplicate element

...this should be `void (*freeFunc)(void *)` and `freeFunc(el)`.
