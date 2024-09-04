From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] userborn: add updateScript and add nixos test to package.nix
Date: Wed, 04 Sep 2024 13:23:23 +0000
Message-ID: <339469.rc1743790094@nixpkgs.nixlore.dev>
In-Reply-To: <339469.rc1743424275@nixpkgs.nixlore.dev>
References: <339469@nixpkgs.nixlore.dev> <339469.rc1743424275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339469#discussion_r1743790094
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/us/userborn/package.nix b/pkgs/by-name/us/userborn/package.nix
> @@ -33,6 +35,11 @@ rustPlatform.buildRustPackage rec {
>  
>    stripAllList = [ "bin" ];
>  
> +  passthru = {
> +    updateScript = nix-update-script { };
> +    tests.nixos = nixosTests.userborn;

Ah right, I added them, I didn't notice that there were others.
