From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kamp: init at 0.2.1
Date: Wed, 09 Oct 2024 02:24:49 +0000
Message-ID: <347089.rc1792702594@nixpkgs.nixlore.dev>
In-Reply-To: <347089.rc1790395318@nixpkgs.nixlore.dev>
References: <347089@nixpkgs.nixlore.dev> <347089.rc1790395318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347089#discussion_r1792702594
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/kamp/package.nix b/pkgs/tools/misc/kamp/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  rustPlatform,
> +  fetchFromGitHub,
> +  replaceVars,
> +  perl,
> +  stdenv,
> +}:
> +
> +rustPlatform.buildRustPackage rec {

You can generally use `rec` without problem, it's not necessarily an anti-pattern. `finalAttrs` has some nice properties but its advantages are often overstated or unnecessary.

Unless there's really good reason to use it in a specific case, please don't go recommending it as if it's gospel. It's especially confusing to newcomers.
