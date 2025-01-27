From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixVersions.nix_2_26: init at 2.26.1
Date: Mon, 27 Jan 2025 13:27:30 +0000
Message-ID: <375856.rc1930528121@nixpkgs.nixlore.dev>
In-Reply-To: <375856.patch.062c34cdace4@nixpkgs.nixlore.dev>
References: <375856@nixpkgs.nixlore.dev> <375856.patch.062c34cdace4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375856#discussion_r1930528121
X-GitHub-Login: Mic92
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

I don't think filesets are allows in nixpkgs at the moment because of that nix bug.
