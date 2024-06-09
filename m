From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_=5F7zz:_24.05_=E2=86=92_24.06?=
Date: Sun, 09 Jun 2024 17:14:45 +0000
Message-ID: <318506.rc1632354579@nixpkgs.nixlore.dev>
In-Reply-To: <318506.patch.304772f50a8f@nixpkgs.nixlore.dev>
References: <318506@nixpkgs.nixlore.dev> <318506.patch.304772f50a8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318506#discussion_r1632354579
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/7zz/default.nix b/pkgs/tools/archivers/7zz/default.nix
> @@ -117,6 +119,8 @@ stdenv.mkDerivation (finalAttrs: {
>        package = finalAttrs.finalPackage;
>        command = "7zz --help";
>      };
> +    # used by update script
> +    unfree = _7zz.override { enableUnfree = true; };

also, this is probably fine for the update script, but we should probably note that `_7zz` should never be used anywhere else in the file
