From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rainfrog: init at 0.2.4
Date: Mon, 23 Sep 2024 15:36:02 +0000
Message-ID: <342487.rc1771687452@nixpkgs.nixlore.dev>
In-Reply-To: <342487.rc1771121833@nixpkgs.nixlore.dev>
References: <342487@nixpkgs.nixlore.dev> <342487.rc1771121833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342487#discussion_r1771687452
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

I prefer a `let ... in` over `rec` since [it's slightly better](https://nix.dev/guides/best-practices.html#recursive-attribute-set-rec). But in this case it really doesn't matter.

I know that if I'm going to pick `rec` that the next reviewer will tell me to use `let ... in` again or `finalAttrs`.
