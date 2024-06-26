From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vkd3d-proton: update and adopt
Date: Wed, 26 Jun 2024 14:15:37 +0000
Message-ID: <319877.rc1654960768@nixpkgs.nixlore.dev>
In-Reply-To: <319877.rc1652780117@nixpkgs.nixlore.dev>
References: <319877@nixpkgs.nixlore.dev> <319877.rc1652780117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319877#discussion_r1654960768
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vk/vkd3d-proton/package.nix b/pkgs/by-name/vk/vkd3d-proton/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  strictDeps = true;
> +
> +  postPatch = ''
> +    substituteInPlace meson.build \
> +      --replace "vkd3d_build = vcs_tag(" \
> +                "vkd3d_build = vcs_tag( fallback : '$(cat .nixpkgs-auxfiles/vkd3d_build)'", \
> +      --replace "vkd3d_version = vcs_tag(" \

Done.
