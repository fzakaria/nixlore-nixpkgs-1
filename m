From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: lib.asserts migrate to doc-comments
Date: Tue, 05 Mar 2024 00:10:00 +0000
Message-ID: <292310.rc1511963450@nixpkgs.nixlore.dev>
In-Reply-To: <292310.rc1510195071@nixpkgs.nixlore.dev>
References: <292310@nixpkgs.nixlore.dev> <292310.rc1510195071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292310#discussion_r1511963450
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

Yeah, I'm aware this isn't possible to be done automatically and will need someone to manually adjust all the code, which is why I mentioned it's optional and we can do a pass to improve the contents later.
