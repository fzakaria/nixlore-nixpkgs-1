From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: lib.asserts migrate to doc-comments
Date: Mon, 04 Mar 2024 16:25:34 +0000
Message-ID: <292310.rc1511436885@nixpkgs.nixlore.dev>
In-Reply-To: <292310.rc1510195071@nixpkgs.nixlore.dev>
References: <292310@nixpkgs.nixlore.dev> <292310.rc1510195071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292310#discussion_r1511436885
X-GitHub-Login: hsjobeki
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

While this looks much better we unfortunately cannot do this automatically with the codemod.
fyi: You can try it yourself
`nix run github:nix-community/noogle#codemod <filename or folder>`
This is in fact how this PR and the larger one #262987 is created.

My goal is to batch out small merges to reduce the changeset of this big PR to something close to 0
