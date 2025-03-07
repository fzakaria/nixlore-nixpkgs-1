From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixVersions.nix_2_26: Update and improve packaging
Date: Fri, 07 Mar 2025 13:21:56 +0000
Message-ID: <383508.rc1985052240@nixpkgs.nixlore.dev>
In-Reply-To: <383508.rc1984402300@nixpkgs.nixlore.dev>
References: <383508@nixpkgs.nixlore.dev> <383508.rc1984402300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383508#discussion_r1985052240
X-GitHub-Login: roberth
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

This line is vendored and not used. I'll make that more explicit.
