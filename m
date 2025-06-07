From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/jenkins: Introduce javaPackage option; Bump Java version to 21
Date: Sat, 07 Jun 2025 08:53:34 +0000
Message-ID: <412480.rc2133661295@nixpkgs.nixlore.dev>
In-Reply-To: <412480.rc2133502675@nixpkgs.nixlore.dev>
References: <412480@nixpkgs.nixlore.dev> <412480.rc2133502675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412480#discussion_r2133661295
X-GitHub-Login: felixsinger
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

The Jenkins CI controller has a built-in buildnode, which may or may not be used, and I assume this option configures its packages. So while one might want to use a stripped down Java for running Jenkins, they might want to use a "normal" one for the buildnode.

However, I think it's good to keep it in sync, but it doesn't necessarily have to be the same.
