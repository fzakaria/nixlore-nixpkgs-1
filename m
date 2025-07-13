From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redlib: Use the unstable git updater
Date: Sun, 13 Jul 2025 15:02:07 +0000
Message-ID: <424795.rc2203419841@nixpkgs.nixlore.dev>
In-Reply-To: <424795.patch.91fa92153788@nixpkgs.nixlore.dev>
References: <424795@nixpkgs.nixlore.dev> <424795.patch.91fa92153788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424795#discussion_r2203419841
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/redlib/package.nix b/pkgs/by-name/re/redlib/package.nix
> @@ -63,6 +64,7 @@ rustPlatform.buildRustPackage rec {
>  
>    passthru.tests = {
>      inherit (nixosTests) redlib;
> +    updateScript = unstableGitUpdater { };
>    };

Sorry, I didn't notice earlier, but this adds `passthru.tests.updateScript`. Surely you want `passthru.updateScript`, though?
