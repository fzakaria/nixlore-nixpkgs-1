From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/jenkins: Introduce javaPackage option; Bump Java version to 21
Date: Sat, 07 Jun 2025 08:58:52 +0000
Message-ID: <412480.rc2133664685@nixpkgs.nixlore.dev>
In-Reply-To: <412480.rc2133502675@nixpkgs.nixlore.dev>
References: <412480@nixpkgs.nixlore.dev> <412480.rc2133502675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412480#discussion_r2133664685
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

My personal opinion is that the built-in build node shouldn't do much and should be kept dumb as possible. So I actually would move the default config to an example config and keep the defaults empty, but that's something to discuss in another PR. :)
