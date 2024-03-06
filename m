From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: lib.asserts migrate to doc-comments
Date: Wed, 06 Mar 2024 07:47:32 +0000
Message-ID: <292310.rc1513975207@nixpkgs.nixlore.dev>
In-Reply-To: <292310.rc1510179046@nixpkgs.nixlore.dev>
References: <292310@nixpkgs.nixlore.dev> <292310.rc1510179046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292310#discussion_r1513975207
X-GitHub-Login: fricklerhandwerk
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

I suggest not adding another layer of magic and instead leaving it at the explicit `{.example}` blocks. The rationale is that otherwise you'll have to know yet another rule you must follow.
