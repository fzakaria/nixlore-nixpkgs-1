From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] importNpmLock.buildNodeModules: init
Date: Tue, 13 Aug 2024 22:58:29 +0000
Message-ID: <333137.rc1716064781@nixpkgs.nixlore.dev>
In-Reply-To: <333137.patch.9c7ff7277cdc@nixpkgs.nixlore.dev>
References: <333137@nixpkgs.nixlore.dev> <333137.patch.9c7ff7277cdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333137#discussion_r1716064781
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -287,6 +287,34 @@ buildNpmPackage {
>  }
>  ```
>  
> +#### importNpmLock.buildNodeModules {#javascript-buildNpmPackage-importNpmLock.buildNodeModules}
> +
> +`importNpmLock.buildNodeModules` is a Nix function that requires the following optional arguments:

Are they _all_ optional? It also takes in a `nodejs` argument which must be specified.

From reading the function implementation, there's a bit of `xor` behavior here. If `npmRoot` is `null`, then `package` and `packageLock` need to be specified. If it's set, then they both can be omitted.

That would be good to document here.
