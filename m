From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: lib.asserts migrate to doc-comments
Date: Sun, 03 Mar 2024 06:37:06 +0000
Message-ID: <292310.rc1510195071@nixpkgs.nixlore.dev>
In-Reply-To: <292310.patch.9f1b6f705761@nixpkgs.nixlore.dev>
References: <292310@nixpkgs.nixlore.dev> <292310.patch.9f1b6f705761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292310#discussion_r1510195071
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/asserts.nix b/lib/asserts.nix
> @@ -2,78 +2,122 @@
> [...]
>  
> -       assert assertMsg ("foo" == "bar") "foo is not bar, silly"; ""
> -       stderr> error: foo is not bar, silly
> +    ```nix
> +    assertMsg false "nope"
> +    stderr> error: nope
> +    assert assertMsg ("foo" == "bar") "foo is not bar, silly"; ""
> +    stderr> error: foo is not bar, silly

This is a separate comment because I'm ok making it optional and doing a pass on all of this later, since it involves a lot more work.
(applies to other functions too)

The [conventions](https://github.com/NixOS/nixpkgs/blob/master/doc/README.md#documentation-conventions) we reached make it easier for people to understand that this is code inside a repl and for them to replicate the example:

```suggestion
    nix-repl> pkgs.lib.assertMsg false "nope"
    error:
           … in the right operand of the OR (||) operator
           (some output removed for clarity)
           error: nope
    nix-repl> assert pkgs.lib.assertMsg ("foo" == "bar") "foo is not bar, silly"; ""
    error:
           … in the condition of the assert statement
           (some output removed for clarity)
           error: foo is not bar, silly
```
