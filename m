From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Warpgate: init at 0.17.0
Date: Thu, 26 Jun 2025 10:47:06 +0000
Message-ID: <409821.rc2168773773@nixpkgs.nixlore.dev>
In-Reply-To: <409821.patch.16c01fbc4de6@nixpkgs.nixlore.dev>
References: <409821@nixpkgs.nixlore.dev> <409821.patch.16c01fbc4de6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409821#discussion_r2168773773
X-GitHub-Login: yuyuyureka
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

We prefer fetchNpmDeps because this does not require copying the package-lock.json to nixpkgs
