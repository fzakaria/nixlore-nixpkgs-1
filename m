From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: init lists.uniqueStrings
Date: Wed, 13 Nov 2024 11:50:39 +0000
Message-ID: <355616.rc1840119590@nixpkgs.nixlore.dev>
In-Reply-To: <355616.patch.78ac637056ad@nixpkgs.nixlore.dev>
References: <355616@nixpkgs.nixlore.dev> <355616.patch.78ac637056ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355616#discussion_r1840119590
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -1766,6 +1766,9 @@ rec {
>    /**
>      Remove duplicate elements from the `list`. O(n^2) complexity.
>  
> +    :::{.note}
> +    If the list contains only strings complexity can be reduced to O(n) by using [`lib.lists.uniqueStrings`](#function-library-lib.lists.uniqueStrings) instead.

```suggestion
    If the list only contains strings, the complexity can be reduced to O(n log n) by using [`lib.lists.uniqueStrings`](#function-library-lib.lists.uniqueStrings) instead.
```

Nix performs a sort internally on symbol ids, which is $$n\ \log\ n$$. Probably a $$\log\ n$$ that pales in comparison to interpretation overhead etc.
