From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonar-scanner-cli: 4.7.0.2747 -> 6.2.1.4610
Date: Mon, 29 Jul 2024 16:17:22 +0000
Message-ID: <329764.rc1695509948@nixpkgs.nixlore.dev>
In-Reply-To: <329764.patch.15274d3efe10@nixpkgs.nixlore.dev>
References: <329764@nixpkgs.nixlore.dev> <329764.patch.15274d3efe10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329764#discussion_r1695509948
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sonar-scanner-cli/default.nix b/pkgs/tools/security/sonar-scanner-cli/default.nix
> @@ -1,47 +1,55 @@
> [...]
> -  src = fetchurl sonarScannerArchPackage.${stdenv.hostPlatform.system} or (throw "unsupported system ${stdenv.hostPlatform.system}");
> +  mvnHash = "sha256-V+6PQmYkASTQGb0LoQHewkwn9baNUGaOU5IuBzJcLuY=";
>  
> -  nativeBuildInputs = [ unzip ];
> +  mvnParameters = toString [
> +    # TODO: Set the project revision if patches upstreamed (https://github.com/SonarSource/sonar-scanner-cli/pull/185).
> +    #
> +    # "-Drevision=${version}"

Upstream has already considered the Maven CI friendly features and decided not to use them since they're a bit annoying to use with parent POMs (requires flattening).

Removing.
