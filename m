From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-24.05] klee: make llvmPackages and uclibc overridable
Date: Mon, 24 Jun 2024 05:50:37 +0000
Message-ID: <322101.rc1650381868@nixpkgs.nixlore.dev>
In-Reply-To: <322101.rc1650336132@nixpkgs.nixlore.dev>
References: <322101@nixpkgs.nixlore.dev> <322101.rc1650336132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322101#discussion_r1650381868
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/klee/klee-uclibc.nix b/pkgs/applications/science/logic/klee/klee-uclibc.nix
> @@ -88,13 +88,19 @@ in stdenv.mkDerivation rec {
> [...]
>  
> +  enableParallelBuilding = true;
> +
> +  passthru.updateScript = nix-update-script {
> +    extraArgs = [ "--version-regex" "v(\d\.\d)" ];
> +  };
> +
>    meta = with lib; {

There is no mainProgram in this derivation but there is in the other one.
