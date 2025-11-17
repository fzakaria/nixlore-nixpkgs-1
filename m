From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dawarich: init at 0.37.3, nixos/dawarich: init
Date: Mon, 17 Nov 2025 19:36:52 +0000
Message-ID: <423867.rc2535300405@nixpkgs.nixlore.dev>
In-Reply-To: <423867.patch.23d92890e0d3@nixpkgs.nixlore.dev>
References: <423867@nixpkgs.nixlore.dev> <423867.patch.23d92890e0d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423867#discussion_r2535300405
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/dawarich/package.nix b/pkgs/by-name/da/dawarich/package.nix
> @@ -0,0 +1,167 @@
> [...]
> +  '';
> +
> +  dawarichGems =
> +    let
> +      gemset' = gemset // {
> +        # This gem attempts to build h3 using cmake, but fails because that is not in the path
> +        # Use h3 from nixpkgs instead, and reduce closure size by deleting the h3 source code
> +        h3 = gemset.h3 // {

Should we add this to the default gemset overrides instead?
