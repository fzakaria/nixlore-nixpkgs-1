From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.quantities: prevent arbitrary code eval
Date: Sun, 08 Sep 2024 11:51:36 +0000
Message-ID: <339916.rc1749203368@nixpkgs.nixlore.dev>
In-Reply-To: <339916.patch.131d5e485846@nixpkgs.nixlore.dev>
References: <339916@nixpkgs.nixlore.dev> <339916.patch.131d5e485846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339916#discussion_r1749203368
X-GitHub-Login: risicle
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

```suggestion
      url = "https://github.com/python-quantities/python-quantities/commit/329433cac3776d58b208952e328014f716cdfa92.patch";
```

Direct commit references are usually preferred (hash unchanged in this case)
