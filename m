From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cozy: 1.2.1 -> 1.3.0 (was: apply upstream patch to fix invalidversion issue)
Date: Sun, 03 Mar 2024 15:11:07 +0000
Message-ID: <291400.rc1510295577@nixpkgs.nixlore.dev>
In-Reply-To: <291400.patch.c43a2853d1ca@nixpkgs.nixlore.dev>
References: <291400@nixpkgs.nixlore.dev> <291400.patch.c43a2853d1ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291400#discussion_r1510295577
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/cozy/default.nix b/pkgs/applications/audio/cozy/default.nix
> @@ -39,6 +40,15 @@ python3Packages.buildPythonApplication rec {
>      gobject-introspection
>    ];
>  
> +  patches = [
> +    (fetchpatch  {
> +        name = "invalid-version-gsettings";
> +        url = "https://patch-diff.githubusercontent.com/raw/geigi/cozy/pull/762.patch";

can you fetch the commit instead of the pull request? I know for sure that this kind of urls change when the pull request is force-pushed, and maybe it disappears when users are deleted.
