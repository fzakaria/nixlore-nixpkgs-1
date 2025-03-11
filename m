From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloud31Packages.apps.memories: package by hand to remove pre-compiled binaries; nextcloud31Packages.apps.recognize: more cleanup
Date: Tue, 11 Mar 2025 18:03:53 +0000
Message-ID: <388067.rc1989867499@nixpkgs.nixlore.dev>
In-Reply-To: <388067.patch.2bd9e401fd39@nixpkgs.nixlore.dev>
References: <388067@nixpkgs.nixlore.dev> <388067.patch.2bd9e401fd39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388067#discussion_r1989867499
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/thirdparty.nix b/pkgs/servers/nextcloud/packages/thirdparty.nix
> @@ -5,10 +5,11 @@ _:
> [...]
>      self: super: {
> -
>        hmr_enabler = callPackage ./apps/hmr_enabler.nix { };
> -      recognize = callPackage ./apps/recognize.nix { inherit ncVersion; };
>  
> +      memories = callPackage ./apps/memories.nix { inherit ncVersion; };
> +
> +      recognize = callPackage ./apps/recognize.nix { inherit ncVersion; };

Hmm... I'm wondering if we should just throw the ncVersion into the scope here, then every app in here gets it injected by callPackage.
