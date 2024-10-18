From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.obs-multi-rtmp: fix build
Date: Fri, 18 Oct 2024 08:44:23 +0000
Message-ID: <349358.rc1806122150@nixpkgs.nixlore.dev>
In-Reply-To: <349358.rc1805690261@nixpkgs.nixlore.dev>
References: <349358@nixpkgs.nixlore.dev> <349358.rc1805690261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349358#discussion_r1806122150
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-multi-rtmp/default.nix b/pkgs/applications/video/obs-studio/plugins/obs-multi-rtmp/default.nix
> @@ -11,6 +11,8 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-MRBQY9m6rj8HVdn58mK/Vh07FSm0EglRUaP20P3FFO4=";
>    };
>  
> +  patches = [ ./fix-qt.patch ];

To clarify, this is what we like to do for merged commits (which this is)

Doing it on in-review commits off a pr is disliked as the commit can disappear when the branch is deleted or force pushed over in review. In that case committing the patch is preferred.

---

If you could also add a comment saying to remove it next release that'd be perfect. Thanks Jack
