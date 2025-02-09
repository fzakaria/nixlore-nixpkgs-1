From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixVersions.nix_2_26: init at 2.26.1
Date: Sun, 09 Feb 2025 20:08:56 +0000
Message-ID: <375856.rc1948229372@nixpkgs.nixlore.dev>
In-Reply-To: <375856.rc1930528121@nixpkgs.nixlore.dev>
References: <375856@nixpkgs.nixlore.dev> <375856.rc1930528121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375856#discussion_r1948229372
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/2_26/src/external-api-docs/package.nix b/pkgs/tools/package-management/nix/2_26/src/external-api-docs/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  inherit version;
> +
> +  workDir = ./.;
> +  fileset =
> +    let
> +      cpp = fileset.fileFilter (file: file.hasExt "cc" || file.hasExt "h");
> +    in
> +    fileset.unions [

I feel like we don't have the right info yet to base a decision on. I'd suggest to keep it as is for now and perhaps revisit the presence of unused `fileset` attrs in 2.27.
