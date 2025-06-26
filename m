From: "alemonmk" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Warpgate: init at 0.17.0
Date: Thu, 26 Jun 2025 16:33:14 +0000
Message-ID: <409821.rc2169458861@nixpkgs.nixlore.dev>
In-Reply-To: <409821.rc2168773773@nixpkgs.nixlore.dev>
References: <409821@nixpkgs.nixlore.dev> <409821.rc2168773773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409821#discussion_r2169458861
X-GitHub-Login: alemonmk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/warpgate/package.nix b/pkgs/by-name/wa/warpgate/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +      buildNpmPackage {
> +        pname = "${finalAttrs.pname}-web";
> +        version = finalAttrs.version;
> +
> +        src = finalAttrs.src;
> +        sourceRoot = "${finalAttrs.src.name}/warpgate-web";
> +        # removed openapi-generator-cli from package.json to eliminate collision with nativeBuildInputs
> +        npmDeps = importNpmLock {

Just checked, removing that one dependency yields a 1909 loc patch, still better than 8k loc package-lock I guess?
