From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nexus: 3.70.1-02 -> 3.96.3-01, adopt
Date: Mon, 28 Sep 2026 14:42:33 +0000
Message-ID: <418246.rc4123502869@nixpkgs.nixlore.dev>
In-Reply-To: <418246.patch.74c5101cb198@nixpkgs.nixlore.dev>
References: <418246@nixpkgs.nixlore.dev> <418246.patch.74c5101cb198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418246#discussion_r4123502869
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nexus.nix b/nixos/modules/services/web-apps/nexus.nix
> @@ -5,92 +5,120 @@
> [...]
> +          package requires manual intervention before the upgrade.
> +        '';
> +      };
>  
> -      jdkPackage = lib.mkPackageOption pkgs "openjdk8" { };
> +      jdkPackage = lib.mkOption {
> +        type = lib.types.package;
> +        default = if lib.versionAtLeast pkg.version "3.70.5" then pkgs.jdk21_headless else pkgs.openjdk8;

Does nexus 3.70.5 support JDK21? If not, then I'd rather do `lib.versionAtLeast ... "3.71"` (or whatever version started requiring a current OpenJDK version.
