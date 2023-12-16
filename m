From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Sat, 16 Dec 2023 00:35:02 +0000
Message-ID: <272380.rc1428611162@nixpkgs.nixlore.dev>
In-Reply-To: <272380.r1785073864@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.r1785073864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1428611162
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/frostwire/default.nix b/pkgs/applications/networking/p2p/frostwire/default.nix
> @@ -20,61 +23,36 @@ let
> [...]
> -    ( cd desktop
> +  nativeBuildInputs = [ makeWrapper gradle ];
>  
> -      # disable auto-update (anyway it won't update frostwire installed in nix store)
> -      substituteInPlace src/com/frostwire/gui/updates/UpdateManager.java \
> -        --replace 'um.checkForUpdates' '// um.checkForUpdates'
> +  postPatch = ''
> +    cd desktop

Wouldn't sourceRoot be more correct here?
