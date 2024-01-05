From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.codeium: refactor with melpaBuild
Date: Fri, 05 Jan 2024 13:51:02 +0000
Message-ID: <278918.rc1442914432@nixpkgs.nixlore.dev>
In-Reply-To: <278918.patch.bfb4abb9eb8d@nixpkgs.nixlore.dev>
References: <278918@nixpkgs.nixlore.dev> <278918.patch.bfb4abb9eb8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278918#discussion_r1442914432
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/codeium/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/codeium/default.nix
> @@ -8,14 +9,24 @@ trivialBuild {
> [...]
> -  postPatch = ''
> -    substituteInPlace codeium.el --subst-var-by codeium ${pkgs.codeium}/bin/codeium_language_server
> +  recipe = writeText "recipe" ''
> +    (codeium
> +      :repo "Exafunction/codeium.el"
> +      :fetcher github
> +      :files
> +      ("*.el"))

Using the default value of `:files` should be enough.
```suggestion
    (codeium
      :repo "Exafunction/codeium.el"
      :fetcher github)
```
