From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] distrobox: 1.6.0.1 -> 1.7.0.1
Date: Sun, 17 Mar 2024 09:58:43 +0000
Message-ID: <296599.rc1527461356@nixpkgs.nixlore.dev>
In-Reply-To: <296599.patch.fd26721fcace@nixpkgs.nixlore.dev>
References: <296599@nixpkgs.nixlore.dev> <296599.patch.fd26721fcace@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296599#discussion_r1527461356
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/distrobox/default.nix b/pkgs/applications/virtualization/distrobox/default.nix
> @@ -17,7 +17,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>    nativeBuildInputs = [ makeWrapper ];
>  
>    # https://github.com/89luca89/distrobox/pull/1080
> -  patches = [ ./always-mount-nix.patch ];
> +  patches = [ (lib.optional (lib.versionOlder finalAttrs.version "1.7.0.1") ./always-mount-nix.patch) ];

This won't work as written; anyway, the patch (and file) should just be removed if it's no longer needed.
