From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rainfrog: init at 0.2.4
Date: Wed, 25 Sep 2024 12:53:42 +0000
Message-ID: <342487.rc1775175836@nixpkgs.nixlore.dev>
In-Reply-To: <342487.rc1771121833@nixpkgs.nixlore.dev>
References: <342487@nixpkgs.nixlore.dev> <342487.rc1771121833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342487#discussion_r1775175836
X-GitHub-Login: GaetanLepage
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

I don't want to nitpick here, but this is not standard practice in nixpkgs.
I think that if you don't want to use `rec`, the right pattern is `finalAttrs`.
Consistency across the code base is quite valuable according to me.

Feel free to ignore though. This is not a blocker.
