From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.modules: add mkForAllItems
Date: Tue, 28 May 2024 17:07:20 +0000
Message-ID: <314058.rc1617641391@nixpkgs.nixlore.dev>
In-Reply-To: <314058.patch.d376fb3c70f4@nixpkgs.nixlore.dev>
References: <314058@nixpkgs.nixlore.dev> <314058.patch.d376fb3c70f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314058#discussion_r1617641391
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-def.section.md b/nixos/doc/manual/development/option-def.section.md
> @@ -123,3 +123,29 @@ they were declared in separate modules. This can be done using
> [...]
> +The argument to `mkForAllValues` will be merged with every element of the list,
> +or every attribute of the attrset. As usual, use `mkDefault`, `mkForce`,
> +`mkBefore`, `mkAfter`, etc. to control how multiple definitions of an option
> +are combined.
> +
> +`mkForAllValues` can also accept a function which will receive the element
> +index (starting at 1) or attribute name for each element or attribute on which
> +it is used. The result of this function is used as described above.

For modules, it the old way with option merging is still relevant. Would be nice to mention here.

```suggestion
it is used. The result of this function is used as described above.

If you are extending a submodule with new options, and you wish for its documentation to include your additions, you need a different solution: define the option containing the submodule, as if it didn't already exist, but without `description`.
Then the module system will merge the declarations and generate documentation for the combined options.
```
