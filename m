From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: lib.asserts migrate to doc-comments
Date: Sun, 03 Mar 2024 06:03:47 +0000
Message-ID: <292310.rc1510179046@nixpkgs.nixlore.dev>
In-Reply-To: <292310.patch.9f1b6f705761@nixpkgs.nixlore.dev>
References: <292310@nixpkgs.nixlore.dev> <292310.patch.9f1b6f705761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292310#discussion_r1510179046
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/asserts.nix b/lib/asserts.nix
> @@ -2,78 +2,122 @@
> [...]
> -       assert assertMsg ("foo" == "bar") "foo is not bar, silly"; ""
> -       stderr> error: foo is not bar, silly
> +    ```nix
> +    assertMsg false "nope"
> +    stderr> error: nope
> +    assert assertMsg ("foo" == "bar") "foo is not bar, silly"; ""
> +    stderr> error: foo is not bar, silly
> +    ```

It's possible the examples aren't being counted anymore because this is not using the syntax we have for examples. Can you try the following syntax and see if it works?
(applies to other functions too)

```suggestion
    :::{.example}
    # `lib.assertMsg` usage examples
    ```nix
    assertMsg false "nope"
    stderr> error: nope
    assert assertMsg ("foo" == "bar") "foo is not bar, silly"; ""
    stderr> error: foo is not bar, silly
    ```
    :::
```
