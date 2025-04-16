From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] modules: Add `_prefix` module argument, improve error, add docs
Date: Wed, 16 Apr 2025 06:54:39 +0000
Message-ID: <398839.rc2046212249@nixpkgs.nixlore.dev>
In-Reply-To: <398839.patch.736327d6ca40@nixpkgs.nixlore.dev>
References: <398839@nixpkgs.nixlore.dev> <398839.patch.736327d6ca40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398839#discussion_r2046212249
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/module-system/module-system.chapter.md b/doc/module-system/module-system.chapter.md
> @@ -115,3 +115,48 @@ A nominal type marker, always `"configuration"`.
> [...]
> +
> +### `_class` {#module-system-module-argument-_class}
> +
> +The [expected class](#module-system-lib-evalModules-param-class) of the loaded modules.
> +
> +### `_prefix` {#module-system-module-argument-_prefix}
> +
> +The location under which the module is evaluated. This is used to improve error reporting and find the implicit `name` module argument in submodules.

```suggestion
The location under which the module is evaluated.
This is used to improve error reporting and to find the implicit `name` module argument in submodules.
It is exposed as a module argument due to how the module system is implemented, which cannot be avoided without breaking compatibility.
```

I think it's more important to know what's in the PR description: that it's merely an artifact of module system internals, that happens to spill out.
