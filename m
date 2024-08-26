From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codemov: fix build with rust 1.80
Date: Mon, 26 Aug 2024 16:44:25 +0000
Message-ID: <337418.rc1731513215@nixpkgs.nixlore.dev>
In-Reply-To: <337418.patch.f5ce64efffbc@nixpkgs.nixlore.dev>
References: <337418@nixpkgs.nixlore.dev> <337418.patch.f5ce64efffbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337418#discussion_r1731513215
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/codemov/default.nix b/pkgs/tools/misc/codemov/default.nix
> @@ -19,7 +20,16 @@ rustPlatform.buildRustPackage {
> [...]
> -  cargoHash = "sha256-cyzoMD97ofrbm3BDAtl8pSezcM4B2TVbW9V5J6xRVLc=";
> +  cargoHash = "sha256-whGTGJQIjdg/tIm5sZsBs0sbwiRuFIfgYvizmL+sQCE=";
> +
> +  cargoPatches = [
> +    # Fix build with rust 1.80
> +    # https://github.com/sloganking/codemov/pull/16
> +    (fetchpatch2 {
> +      url = "https://github.com/sloganking/codemov/pull/16/commits/ff1aca87d92f76198e7b6bae904f72a94b516c53.patch?full_index=1";

Unmerged patches like this need to be included in Nixpkgs, because URLs like this are not stable — GitHub will GC the commit after a while if the PR is rebased.
