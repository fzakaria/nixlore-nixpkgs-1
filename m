From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: lib.asserts migrate to doc-comments
Date: Mon, 04 Mar 2024 23:58:28 +0000
Message-ID: <292310.rc1511955499@nixpkgs.nixlore.dev>
In-Reply-To: <292310.rc1510179046@nixpkgs.nixlore.dev>
References: <292310@nixpkgs.nixlore.dev> <292310.rc1510179046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292310#discussion_r1511955499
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

> i think we shouldn't add those classes and let the rendering automatically assign those

See [this example](https://nixos.org/manual/nixpkgs/unstable/#ex-dockerTools-streamLayeredImage-exploringlayers) for a more complicated case - the example itself contains paragraphs of explanation along with multiple code boxes.

If we want the rendering to automatically convert the content of the examples header into the `:::{.example ...}` syntax, I think we'll end up having to force some structure on the content of the examples header. My first idea is something like:

- Each example inside the examples header needs to have its own sub-header:
    ```
    # Examples
    ## `lib.assertMsg` usage examples
    ... content
    ## Some other example header here
    ... content
    ```
- The content of each sub-header will be included within a `:::{.example}` block (and the sub-header becomes the header for the example block)

However, IMO if we're forcing this kind of structure in the examples header to only then transform into `:::{.example}` blocks, might as well cut this step and just ask people to organise the examples inside `:::{.example}` blocks directly.
