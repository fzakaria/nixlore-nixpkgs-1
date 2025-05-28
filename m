From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] isabelle: 2024 -> 2025
Date: Wed, 28 May 2025 16:44:46 +0000
Message-ID: <389562.rc2112338674@nixpkgs.nixlore.dev>
In-Reply-To: <389562.patch.8b5d0ebbbd63@nixpkgs.nixlore.dev>
References: <389562@nixpkgs.nixlore.dev> <389562.patch.8b5d0ebbbd63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389562#discussion_r2112338674
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18364,19 +18364,13 @@ with pkgs;
>    isabelle = callPackage ../by-name/is/isabelle/package.nix {
>      polyml = polyml.overrideAttrs {
>        pname = "polyml-for-isabelle";
> -      version = "2024";
> +      version = "2025";

Is this override needed?

In https://github.com/NixOS/nixpkgs/pull/411760 we're making a warning about version overriding more effective, and it's triggering for this override. I suspect the best solution is to just drop this line, assuming it was only here because `src` was previously overridden.
