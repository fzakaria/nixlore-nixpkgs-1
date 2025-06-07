From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/jenkins: Introduce javaPackage option; Bump Java version to 21
Date: Sat, 07 Jun 2025 07:03:59 +0000
Message-ID: <412480.rc2133502675@nixpkgs.nixlore.dev>
In-Reply-To: <412480.patch.d1f0807db5ba@nixpkgs.nixlore.dev>
References: <412480@nixpkgs.nixlore.dev> <412480.patch.d1f0807db5ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412480#discussion_r2133502675
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/jenkins/default.nix b/nixos/modules/services/continuous-integration/jenkins/default.nix
> @@ -89,11 +83,13 @@ in
> [...]
> +      javaPackage = lib.mkPackageOption pkgs "jdk21" { };
> +
>        packages = lib.mkOption {
>          default = [
>            pkgs.stdenv
>            pkgs.git
> -          pkgs.jdk17
> +          pkgs.jdk21

i am no expert here. but does it make sense to use the `cfg.javaPackage` ?
