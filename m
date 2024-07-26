From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dependency-track: init at 4.11.6
Date: Fri, 26 Jul 2024 21:52:27 +0000
Message-ID: <328669.rc1693635322@nixpkgs.nixlore.dev>
In-Reply-To: <328669.rc1692990827@nixpkgs.nixlore.dev>
References: <328669@nixpkgs.nixlore.dev> <328669.rc1692990827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328669#discussion_r1693635322
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maven/build-maven-package.nix b/pkgs/by-name/ma/maven/build-maven-package.nix
> @@ -93,6 +94,7 @@ stdenv.mkDerivation (builtins.removeAttrs args [ "mvnFetchExtraArgs" ] // {
>      runHook preBuild
>  
>      mvnDeps=$(cp -dpR ${fetchedMavenDeps}/.m2 ./ && chmod +w -R .m2 && pwd)
> +    ${afterDepsSetup}

We are not going to discuss here about our tooling. This should definitely go in another commit though.
