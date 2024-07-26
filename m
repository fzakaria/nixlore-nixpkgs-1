From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dependency-track: init at 4.11.6
Date: Fri, 26 Jul 2024 16:39:58 +0000
Message-ID: <328669.rc1693335478@nixpkgs.nixlore.dev>
In-Reply-To: <328669.rc1692990827@nixpkgs.nixlore.dev>
References: <328669@nixpkgs.nixlore.dev> <328669.rc1692990827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328669#discussion_r1693335478
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maven/build-maven-package.nix b/pkgs/by-name/ma/maven/build-maven-package.nix
> @@ -93,6 +94,7 @@ stdenv.mkDerivation (builtins.removeAttrs args [ "mvnFetchExtraArgs" ] // {
>      runHook preBuild
>  
>      mvnDeps=$(cp -dpR ${fetchedMavenDeps}/.m2 ./ && chmod +w -R .m2 && pwd)
> +    ${afterDepsSetup}

Mostly because GitHub is a mess :(
GitHub is PR- and merge-centric.

Because of it, it is better to at least open a PR for the change in Maven, so that the discussions about Maven (that affects all Java+Maven packages) can happen without clobbering the discussion on the inclusion of this package.

Imagine that instead of Maven a similar proposal was made for a Meson package, and I believe you will understand the dimensions of it. Fortunately (yet?) Maven is not so popular in order to cause mass rebuilds.

This is more preeminent given that when I tried to run nixpkgs-review it got stuck building many unrelated packages.

(this is why so many oldschoool developers use e-mail...)
