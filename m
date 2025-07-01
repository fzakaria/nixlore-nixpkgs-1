From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README.md: discourage overrideAttrs within Nixpkgs
Date: Tue, 01 Jul 2025 22:35:42 +0000
Message-ID: <421201.rc2178658408@nixpkgs.nixlore.dev>
In-Reply-To: <421201.rc2178473104@nixpkgs.nixlore.dev>
References: <421201@nixpkgs.nixlore.dev> <421201.rc2178473104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421201#discussion_r2178658408
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -454,6 +454,23 @@ See the Nixpkgs manual for more details on [standard meta-attributes](https://ni
>  
>  Import From Derivation can be worked around in some cases by committing generated intermediate files to version control and reading those instead.
>  
> +## `overrideAttrs` and `overridePythonAttrs`
> +
> +Please do not introduce new uses of `overrideAttrs` or `overridePythonAttrs` in Nixpkgs.

It would be better to introduce an `.override` parameter to select between the versions, or to have some other internal logic for it like a generic builder function. Actually I can’t remember seeing many instances of `overrideAttrs` being used this way at all; maybe it’s more common in the Python package set.
