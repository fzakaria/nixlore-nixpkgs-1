From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sweethome3d: fix list of platforms and darwin build
Date: Fri, 29 Nov 2024 22:03:17 +0000
Message-ID: <359837.rc1863957971@nixpkgs.nixlore.dev>
In-Reply-To: <359837.patch.ea674d1f23bf@nixpkgs.nixlore.dev>
References: <359837@nixpkgs.nixlore.dev> <359837.patch.ea674d1f23bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359837#discussion_r1863957971
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sweethome3d/default.nix b/pkgs/applications/misc/sweethome3d/default.nix
> @@ -100,7 +99,7 @@ let
>        inherit description;
>        inherit license;
>        maintainers = [ lib.maintainers.edwtjo ];
> -      platforms = lib.platforms.linux;
> +      platforms = jdk.meta.platforms;

nit
```suggestion
      inherit (jdk.meta) platforms;
```
