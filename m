From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rainfrog: init at 0.2.4
Date: Wed, 25 Sep 2024 13:23:12 +0000
Message-ID: <342487.rc1775224676@nixpkgs.nixlore.dev>
In-Reply-To: <342487.rc1771121833@nixpkgs.nixlore.dev>
References: <342487@nixpkgs.nixlore.dev> <342487.rc1771121833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342487#discussion_r1775224676
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rainfrog/package.nix b/pkgs/by-name/ra/rainfrog/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  rustPlatform,
> +}:
> +let
> +  version = "0.2.3";
> +in
> +rustPlatform.buildRustPackage {
> +  inherit version;
> +  pname = "rainfrog";

To some extend I'd agree. But in other places they use `let ... in` and in others they use finalAttrs. nix.dev lists the former as an alternative.

To me these nitpicks (where there is really not even a small technical benefit of one over the other) are a bit too much, and honestly it would be nice if we could avoid it. Not neccessarily only directed to you, but it's a general sentiment that loads of people have.
