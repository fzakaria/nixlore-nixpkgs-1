From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] modules: Add `_prefix` module argument, improve error, add docs
Date: Wed, 16 Apr 2025 06:50:01 +0000
Message-ID: <398839.rc2046205211@nixpkgs.nixlore.dev>
In-Reply-To: <398839.patch.736327d6ca40@nixpkgs.nixlore.dev>
References: <398839@nixpkgs.nixlore.dev> <398839.patch.736327d6ca40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398839#discussion_r2046205211
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/module-system/module-system.chapter.md b/doc/module-system/module-system.chapter.md
> @@ -115,3 +115,48 @@ A nominal type marker, always `"configuration"`.
> [...]
> +
> +### `_prefix` {#module-system-module-argument-_prefix}
> +
> +The location under which the module is evaluated. This is used to improve error reporting and find the implicit `name` module argument in submodules.
> +
> +It is a good practice not to rely on `_prefix`. A module should not make assumptions about its location in the configuration tree.
> +For example, the root of a NixOS configuration may have a non-empty prefix, for example when it is a specialisation, or when it is part of a larger, multi-host configuration such as a [NixOS test](https://nixos.org/manual/nixos/unstable/#sec-nixos-tests).
> +Any dependencies on `_prefix` should be replaced with explicit options, whose default definitions can be provided by the module that imports them.

```suggestion
Instead of depending on `_prefix` use explicit options, whose default definitions can be provided by the module that imports them.
```

You're writing it as if there already were dependencies :)
