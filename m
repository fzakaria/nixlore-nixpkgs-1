From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.quantities: prevent arbitrary code eval
Date: Sun, 08 Sep 2024 13:12:23 +0000
Message-ID: <339916.rc1749228874@nixpkgs.nixlore.dev>
In-Reply-To: <339916.rc1749203368@nixpkgs.nixlore.dev>
References: <339916@nixpkgs.nixlore.dev> <339916.rc1749203368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339916#discussion_r1749228874
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/quantities/default.nix b/pkgs/development/python-modules/quantities/default.nix
> @@ -12,21 +13,31 @@
> [...]
> +    hash = "sha256-N20xfzGtM0VnfkJtzMytNLySTkgVz2xf1nEJxlwBSCI=";
>    };
>  
> -  nativeBuildInputs = [
> +  patches = [
> +    (fetchpatch2 {
> +      name = "prevent-arbitrary-code-eval.patch";
> +      url = "https://github.com/python-quantities/python-quantities/pull/236.patch";

Since the PR has been merged this is fine.
