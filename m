From: "Silver-Golden" <Silver-Golden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Sat, 18 Nov 2023 22:00:19 +0000
Message-ID: <265783.rc1398277309@nixpkgs.nixlore.dev>
In-Reply-To: <265783.rc1398057975@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev> <265783.rc1398057975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#discussion_r1398277309
X-GitHub-Login: Silver-Golden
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

FHS? That dosent bring up any meaningful results when I search for it.  
is it to put it into its won namspacef folder like ``$out/bwdc/`` ?
