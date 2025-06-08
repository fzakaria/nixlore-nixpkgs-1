From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.evalModules: add graph attribute
Date: Sun, 08 Jun 2025 15:57:43 +0000
Message-ID: <403839.rc2134751621@nixpkgs.nixlore.dev>
In-Reply-To: <403839.patch.5186921dedc5@nixpkgs.nixlore.dev>
References: <403839@nixpkgs.nixlore.dev> <403839.patch.5186921dedc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403839#discussion_r2134751621
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/module-system/module-system.chapter.md b/doc/module-system/module-system.chapter.md
> @@ -115,3 +115,12 @@ A nominal type marker, always `"configuration"`.
> [...]
>  The [`class` argument](#module-system-lib-evalModules-param-class).
> +
> +#### `graph` {#module-system-lib-evalModules-return-value-graph}
> +
> +Represents all the modules that took part in the evaluation.
> +It is a list of `ModuleGraph` where `ModuleGraph` has the following attributes:
> +
> +- `key`: `string`

`file` seems useful for troubleshooting and should also be in the module attrset.
This is not implemented yet.

```suggestion
- `key`: `string` for the purpose of module deduplication and `disabledModules`
- `file`: `string` for the purpose of error messages and warnings
```
