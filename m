From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/scripts/update.nix: Fix reverse toposort with independent packages
Date: Tue, 06 May 2025 21:40:09 +0000
Message-ID: <404751.rc2076350800@nixpkgs.nixlore.dev>
In-Reply-To: <404751.patch.ba986f9464df@nixpkgs.nixlore.dev>
References: <404751@nixpkgs.nixlore.dev> <404751.patch.ba986f9464df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404751#discussion_r2076350800
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update.py b/maintainers/scripts/update.py
> @@ -15,6 +15,9 @@
>  Order = Literal["arbitrary", "reverse-topological", "topological"]
>  
>  
> +FAKE_ROOT_FOR_INDEPENDENT_DEPENDENCIES = "::fake_root_for_independent_dependencies"

I like to use `Final` for these globals, since it makes the type checker yell if they are ever assigned. And I'm switching this to a tuple, because of the second suggestion below.

```suggestion
FAKE_ROOTS_FOR_INDEPENDENT_DEPENDENCIES: Final[Sequence[str]] = ("::fake_root_for_independent_dependencies",)
```
