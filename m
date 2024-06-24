From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-24.05] klee: make llvmPackages and uclibc overridable
Date: Mon, 24 Jun 2024 05:01:46 +0000
Message-ID: <322101.rc1650336132@nixpkgs.nixlore.dev>
In-Reply-To: <322101.patch.faf51610f14d@nixpkgs.nixlore.dev>
References: <322101@nixpkgs.nixlore.dev> <322101.patch.faf51610f14d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322101#discussion_r1650336132
X-GitHub-Login: RossComputerGuy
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

Did `mainProgram` get missed?
