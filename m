From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: add `filterMap`
Date: Thu, 11 Jul 2024 14:00:11 +0000
Message-ID: <323549.rc1674070079@nixpkgs.nixlore.dev>
In-Reply-To: <323549.rc1674056956@nixpkgs.nixlore.dev>
References: <323549@nixpkgs.nixlore.dev> <323549.rc1674056956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323549#discussion_r1674070079
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -403,6 +403,49 @@ rec {
> [...]
> +        http.port = 80;
> +      }
> +    ]
> +    => [ 53 ]
> +    ```
> +
> +    :::
> +  */

Yeah actually we should probably have a more accessible introduction to strictness and then keep it brief here while referring to that section for what it means. That also leaves more space to be more accurate.

```markdown
  # Strictness
  
  Your function `f` is usually [strict](...#strict-simple-function), because otherwise `map f2` or `const []` would have been sufficient.
  When `f` is strict, `filterAttrs f a` is [strict](...#strictness-property) in all items of `a`, to the depth required by `f`.

```
