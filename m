From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Restructure package for easier extension
Date: Wed, 14 Aug 2024 11:45:53 +0000
Message-ID: <287852.rc1716783245@nixpkgs.nixlore.dev>
In-Reply-To: <287852.patch.ba8b6022112a@nixpkgs.nixlore.dev>
References: <287852@nixpkgs.nixlore.dev> <287852.patch.ba8b6022112a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287852#discussion_r1716783245
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/factor.section.md b/doc/languages-frameworks/factor.section.md
> @@ -0,0 +1,187 @@
> [...]
> +})
> +```
> +
> +It is added to `all-packages.nix` as any other application would be.
> +
> +```nix
> +foo = callPackage ../applications/development/foo { };
> +```

According to [`pkgs/by-name/README.md`](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#name-based-package-directories),

> The structure of this directory maps almost directly to top-level package attributes. Add new top-level packages to Nixpkgs using this mechanism [whenever possible](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#limitations).

A single application fits well under pkgs/by-name, and we don't have to add it to `all-packages.nix` unless we need to override the implicit defaults.

```suggestion
```
