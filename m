From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: init at 0.28.2
Date: Mon, 28 Apr 2025 12:46:31 +0000
Message-ID: <402086.rc2063583329@nixpkgs.nixlore.dev>
In-Reply-To: <402086.rc2063525586@nixpkgs.nixlore.dev>
References: <402086@nixpkgs.nixlore.dev> <402086.rc2063525586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402086#discussion_r2063583329
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pk/pkl/package.nix b/pkgs/by-name/pk/pkl/package.nix
> @@ -0,0 +1,83 @@
> +{
> +  stdenv,
> +  lib,
> +  fetchFromGitHub,
> +  gradle,
> +  temurin-bin-21,

> Though in this case it looks like a real mess to patch out so I suppose it's okay.

FWIW the temurin bins stand on the top of the JDK food chain for linux in nixpkgs as they are used to bootstrap source builds...

But then also I cannot even run `nix-shell -p temurin-bin-21 --run "./gradlew tasks"` in their tree because then it wants a JDK 17 as well... I don't understand why but they are very picky about their JDKs... And even outside of a nix build environment the auto-download doesn't seem to work correctly...
