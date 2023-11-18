From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Sat, 18 Nov 2023 05:52:23 +0000
Message-ID: <265783.rc1398102498@nixpkgs.nixlore.dev>
In-Reply-To: <265783.rc1398057975@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev> <265783.rc1398057975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#discussion_r1398102498
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-directory-connector/package.nix b/pkgs/by-name/bi/bitwarden-directory-connector/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +    makeCacheWritable = true;
> +    npmBuildScript = "build:cli:prod";
> +
> +    installPhase = ''
> +      runHook preInstall
> +      mkdir -p $out/bin
> +      cp -R {build-cli,node_modules} $out

To clarify, this is important for when the package is entered into a `buildEnv`, such as with `environment.systemPackages` or `home.packages`. Those paths will get merged together into the env and clutter it up, or even cause spurious conflicts in some cases. So keep `$out` properly namespaced.
