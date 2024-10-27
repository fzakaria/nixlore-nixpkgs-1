From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add linkding package and module
Date: Sun, 27 Oct 2024 09:45:32 +0000
Message-ID: <289760.rc1818025140@nixpkgs.nixlore.dev>
In-Reply-To: <289760.patch.735d474eb167@nixpkgs.nixlore.dev>
References: <289760@nixpkgs.nixlore.dev> <289760.patch.735d474eb167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289760#discussion_r1818025140
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linkding/frontend.nix b/pkgs/by-name/li/linkding/frontend.nix
> @@ -0,0 +1,20 @@
> [...]
> +  common = callPackage ./common.nix { };
> +in
> +buildNpmPackage {
> +  inherit (common) src version npmDepsHash;
> +
> +  pname = "linkding-frontend";
> +
> +  installPhase = ''

Should include runHook preInstall / postInstall
