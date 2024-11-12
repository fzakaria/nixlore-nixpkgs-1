From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maven.mavenPatchPomHook: init, add to buildMavenPackage
Date: Tue, 12 Nov 2024 01:28:20 +0000
Message-ID: <355153.rc1837365686@nixpkgs.nixlore.dev>
In-Reply-To: <355153.patch.ba9a0324d2d4@nixpkgs.nixlore.dev>
References: <355153@nixpkgs.nixlore.dev> <355153.patch.ba9a0324d2d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355153#discussion_r1837365686
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maven/package.nix b/pkgs/by-name/ma/maven/package.nix
> @@ -41,6 +44,15 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> +      makeSetupHook
> +        {
> +          name = "maven-patch-pom-hook";
> +        }
> +        (substituteAll {
> +          src = ./hooks/patch-pom-hook.sh;
> +          xmlstarlet = lib.getExe xmlstarlet;
> +        });

I imagine `makeSetupHook` doesn't have the ability to add on to `PATH`?
