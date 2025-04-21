From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] apparmor: 4.0.3 -> 4.1.0, rewrite
Date: Mon, 21 Apr 2025 09:44:51 +0000
Message-ID: <400430.rc2052199483@nixpkgs.nixlore.dev>
In-Reply-To: <400430.rc2052161166@nixpkgs.nixlore.dev>
References: <400430@nixpkgs.nixlore.dev> <400430.rc2052161166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400430#discussion_r2052199483
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libapparmor/package.nix b/pkgs/by-name/li/libapparmor/package.nix
> @@ -0,0 +1,148 @@
> [...]
> +  dejagnu,
> +
> +  nix-update-script,
> +  nixosTests,
> +  callPackage,
> +}:
> +let
> +  build_src =

This is because the output of the src derivation is the build source after patchPhase, because i copy the build source to store in installPhase. This means i do not need to explicitly pass around the prePatch or any other form of patching here.
