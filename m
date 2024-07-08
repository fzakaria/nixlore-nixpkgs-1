From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [wip] create categories.nix
Date: Mon, 08 Jul 2024 10:01:13 +0000
Message-ID: <325357.rc1668350336@nixpkgs.nixlore.dev>
In-Reply-To: <325357.patch.9cfb472251bd@nixpkgs.nixlore.dev>
References: <325357@nixpkgs.nixlore.dev> <325357.patch.9cfb472251bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325357#discussion_r1668350336
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/categories.nix b/lib/categories.nix
> @@ -0,0 +1,949 @@
> [...]
> +    ```nix
> +    handle = {
> +      # Required
> +      name = "Category Name";
> +      description = ''
> +        Description of category
> +      '';
> +      relatedCategories = [ related01 related02 . . . ];

I think this representation of category relations is too ambiguous. Do I add parent categories here? Children? Siblings? An example would be helpful.

Categories naturally have a forest shape. As I proposed in https://github.com/NixOS/rfcs/pull/146#issuecomment-1719329149 I think we can represent relations as `parentCategory = cat1`, then we can flatten the relations as needed in a post-processing step.

`parentCategories = [ cat1 cat2 ]` (plural) would also work, but I think we can restrict ourselves to a singular parent since packages can have multiple categories.

Alternatively, I propose to omit relations until we have a clearer picture of how categories are used.
