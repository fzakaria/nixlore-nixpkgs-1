From: "chadac" <chadac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] omnicli: init at 2025.4.0
Date: Wed, 09 Apr 2025 21:01:29 +0000
Message-ID: <397421.rc2036137044@nixpkgs.nixlore.dev>
In-Reply-To: <397421.rc2035942137@nixpkgs.nixlore.dev>
References: <397421@nixpkgs.nixlore.dev> <397421.rc2035942137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397421#discussion_r2036137044
X-GitHub-Login: chadac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omnicli/package.nix b/pkgs/by-name/om/omnicli/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  fetchFromGitHub,
> +  lib,
> +  openssl,
> +  perl,
> +  pkg-config,
> +  rustPlatform,
> +}:
> +rustPlatform.buildRustPackage rec {

Is `finalAttrs` preferred over `rec` now? I can see [finalAttrs is used in only 118 places](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+%22buildRustPackage+%28finalAttrs%3A%22&type=code) and [rec is still used in ~1.8k spots](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+%22buildRustPackage+rec+%7B%22&type=code).
