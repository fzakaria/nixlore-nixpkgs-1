From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixVersions.nix_2_26: Update and improve packaging
Date: Fri, 07 Mar 2025 03:41:16 +0000
Message-ID: <383508.rc1984402300@nixpkgs.nixlore.dev>
In-Reply-To: <383508.patch.56515d0f7783@nixpkgs.nixlore.dev>
References: <383508@nixpkgs.nixlore.dev> <383508.patch.56515d0f7783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383508#discussion_r1984402300
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/2_26/packaging/components.nix b/pkgs/tools/package-management/nix/2_26/packaging/components.nix
> @@ -20,13 +29,279 @@ let
>        }_${src.shortRev or "dirty"}";
>  
>    fineVersion = baseVersion + fineVersionSuffix;
> +
> +  root = ../.;
> +
> +  # Indirection for Nixpkgs to override when package.nix files are vendored
> +  filesetToSource = lib.fileset.toSource;

Is this function also affected by the regression fix for fileset? Since this is the nix expression we might break the upgrade path for certain users from old nix versions.
