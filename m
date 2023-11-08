From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Wed, 08 Nov 2023 07:55:49 +0000
Message-ID: <265783.rc1386147639@nixpkgs.nixlore.dev>
In-Reply-To: <265783.r1719592643@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev> <265783.r1719592643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#discussion_r1386147639
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-directory-connector/package.nix b/pkgs/by-name/bi/bitwarden-directory-connector/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    makeCacheWritable = true;
> +    npmBuildScript = "build:cli:prod";
> +
> +    installPhase = ''
> +      runHook preInstall
> +      mkdir -p $out
> +      cp -R {build-cli,node_modules} $out
> +      runHook postInstall

I think it would be a good idea to create a wrapper for `${lib.getExe nodejs} ${connector}/build-cli/bwdc.js` here and set `meta.mainProgram`. Then you can simply refer to `${lib.getExe connector}` in the scripts above.
