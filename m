From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphqurl: add updateScript and testVersion
Date: Tue, 12 Nov 2024 14:00:34 +0000
Message-ID: <336950.rc1838154137@nixpkgs.nixlore.dev>
In-Reply-To: <336950.patch.ed11dd9dbbfd@nixpkgs.nixlore.dev>
References: <336950@nixpkgs.nixlore.dev> <336950.patch.ed11dd9dbbfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336950#discussion_r1838154137
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphqurl/package.nix b/pkgs/by-name/gr/graphqurl/package.nix
> @@ -18,6 +21,15 @@ buildNpmPackage rec {
>  
>    dontNpmBuild = true;
>  
> +  passthru = {
> +    updateScript = gitUpdater { rev-prefix = "v"; };

I believe the gitUpdater will not update npmDepsHash?
