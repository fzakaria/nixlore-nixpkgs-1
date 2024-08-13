From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] importNpmLock.buildNodeModules: init
Date: Tue, 13 Aug 2024 22:58:08 +0000
Message-ID: <333137.rc1716063977@nixpkgs.nixlore.dev>
In-Reply-To: <333137.patch.9c7ff7277cdc@nixpkgs.nixlore.dev>
References: <333137@nixpkgs.nixlore.dev> <333137.patch.9c7ff7277cdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333137#discussion_r1716063977
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -287,6 +287,34 @@ buildNpmPackage {
> [...]
>  
> +#### importNpmLock.buildNodeModules {#javascript-buildNpmPackage-importNpmLock.buildNodeModules}
> +
> +`importNpmLock.buildNodeModules` is a Nix function that requires the following optional arguments:
> +
> +- `npmRoot`: Path to package directory containing the source tree
> +- `package`: Parsed contents of `package.json`
> +- `packageLock`: Parsed contents of `package-lock.json`

What does the word "parsed" mean here? Based on reading the implementation, it expects to receive an `importJSON` return, which means an attrset.

```suggestion
- `package`: Parsed contents of `package.json`, as returned by `lib.importJSON ./my-package.json`
- `packageLock`: Parsed contents of `package-lock.json`, as returned by `lib.importJSON ./my-package-lock.json`.
```
