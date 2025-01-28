From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixVersions.nix_2_26: init at 2.26.1
Date: Tue, 28 Jan 2025 08:59:00 +0000
Message-ID: <375856.rc1931765424@nixpkgs.nixlore.dev>
In-Reply-To: <375856.rc1930528121@nixpkgs.nixlore.dev>
References: <375856@nixpkgs.nixlore.dev> <375856.rc1930528121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375856#discussion_r1931765424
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

The filesets are intentionally dead code to keep the files similar to upstream.

So we're not affected by the bug, but we may remove these filesets anyway. I'm neither convinced to remove them nor keep them.
