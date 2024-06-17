From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix `nix flake show --all-systems` from failing
Date: Mon, 17 Jun 2024 23:40:49 +0000
Message-ID: <320639.rc1643553954@nixpkgs.nixlore.dev>
In-Reply-To: <320639.rc1643552999@nixpkgs.nixlore.dev>
References: <320639@nixpkgs.nixlore.dev> <320639.rc1643552999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320639#discussion_r1643553954
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -46,7 +46,7 @@
>  
>        checks = forAllSystems (system: {
>          tarball = jobs.${system}.tarball;
> -      } // lib.optionalAttrs (self.legacyPackages.${system}.stdenv.isLinux) {
> +      } // lib.optionalAttrs (self.legacyPackages.${system}.stdenv.isLinux && !self.legacyPackages.${system}.targetPlatform.isPower64) {

Done
