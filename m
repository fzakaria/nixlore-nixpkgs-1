From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maven.mavenPatchPomHook: init, add to buildMavenPackage
Date: Tue, 12 Nov 2024 01:35:20 +0000
Message-ID: <355153.rc1837369261@nixpkgs.nixlore.dev>
In-Reply-To: <355153.rc1837365686@nixpkgs.nixlore.dev>
References: <355153@nixpkgs.nixlore.dev> <355153.rc1837365686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355153#discussion_r1837369261
X-GitHub-Login: tomodachi94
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

I'm not sure. I've seen this pattern used twice, so I did something similar (but I made it more override-friendly by using `lib.getExe` in the Nix half of the hook).

https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+%40xmlstarlet%40&type=code
