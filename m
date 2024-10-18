From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.obs-multi-rtmp: fix build
Date: Fri, 18 Oct 2024 01:22:19 +0000
Message-ID: <349358.rc1805690261@nixpkgs.nixlore.dev>
In-Reply-To: <349358.patch.5ad3d0d27f32@nixpkgs.nixlore.dev>
References: <349358@nixpkgs.nixlore.dev> <349358.patch.5ad3d0d27f32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349358#discussion_r1805690261
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-multi-rtmp/default.nix b/pkgs/applications/video/obs-studio/plugins/obs-multi-rtmp/default.nix
> @@ -11,6 +11,8 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-MRBQY9m6rj8HVdn58mK/Vh07FSm0EglRUaP20P3FFO4=";
>    };
>  
> +  patches = [ ./fix-qt.patch ];

Please reference upstream patch by commit using `fetchpatch`.

Like this:
https://github.com/sorayuki/obs-multi-rtmp/commit/a1289fdef404b08a7acbbf0d6d0f93da4c9fc087.patch

(It's preferable not having patches at nixpkgs repository for avoiding to bloat repository and it is easier the upkeep when using fetchpatch, no files for deleting, for example.)
