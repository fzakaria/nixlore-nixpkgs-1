From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lix: package `nix-eval-jobs`
Date: Mon, 24 Mar 2025 18:23:46 +0000
Message-ID: <391402.rc2010717636@nixpkgs.nixlore.dev>
In-Reply-To: <391402.patch.89940769e359@nixpkgs.nixlore.dev>
References: <391402@nixpkgs.nixlore.dev> <391402.patch.89940769e359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391402#discussion_r2010717636
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
> @@ -3,58 +3,81 @@
> [...]
> +        # outer `callPackage` for that.
> +        #
> +        # That *returns* another function which takes the actual build
> +        # dependencies, and that uses the new scope's `self.callPackage` so
> +        # that `nix-eval-jobs` can be built against the correct `lix` version.
> +        lix = self.callPackage (callPackage ./common-lix.nix lix) { };
> +
> +        # TODO: Should this be named `lix-eval-jobs`?

*that* probably should not. or well. idk. the reason for my thought is that maybe we should expose a .nix and a .nix-eval-jobs here? idk.
