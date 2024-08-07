From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.strings.concatMapAttrsStringSep: init
Date: Wed, 07 Aug 2024 03:19:21 +0000
Message-ID: <330010.rc1706328456@nixpkgs.nixlore.dev>
In-Reply-To: <330010.patch.b1371135b5db@nixpkgs.nixlore.dev>
References: <330010@nixpkgs.nixlore.dev> <330010.patch.b1371135b5db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330010#discussion_r1706328456
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -269,6 +269,37 @@ rec {
> [...]
> +    ```nix
> +    concatMapStringAttrsSep "\n" (name: value: "${name}: foo-${value}") { a = "0.1.0"; b = "0.2.0"; }
> +    => "a: foo-0.1.0\nb: foo-0.2.0"
> +    ```
> +
> +    :::
> +  */
> +  concatMapStringAttrsSep =

Shouldn't this be

```suggestion
  concatMapAttrsStringSep =
```

?
