From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Restructure package for easier extension
Date: Fri, 10 Jan 2025 13:17:09 +0000
Message-ID: <287852.rc1910366639@nixpkgs.nixlore.dev>
In-Reply-To: <287852.patch.ba8b6022112a@nixpkgs.nixlore.dev>
References: <287852@nixpkgs.nixlore.dev> <287852.patch.ba8b6022112a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287852#discussion_r1910366639
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/factor.section.md b/doc/languages-frameworks/factor.section.md
> @@ -0,0 +1,219 @@
> [...]
> +   All directories except `bin`, `doc` and `lib` are copied to `out/lib/factor/<vocabRoot>`.
> +3. Even more complex projects that touch multiple vocabulary roots.
> +   Vocabularies must reside under `lib/factor/<root>/<vocab>` with the name-giving vocabulary being in `lib/factor/<vocabRoot>/<vocabName>`.
> +   All directories in `lib/factor` are copied to `out/`.
> +
> +For instance, packaging the Bresenham algorithm for line interpolation looks like this, see `pkgs/development/compilers/factor-lang/vocabs/bresenham` for the complete file:
> +```nix
> +{ factorPackages, fetchFromGitHub }:

Let's format the code inside the documentation using the pinned nixfmt-rfc-style according to Nix RFC 166.

```suggestion
{
  factorPackages,
  fetchFromGitHub,
}:
```
