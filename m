From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab: fix merge requests pages by running script of vue-demi
Date: Mon, 03 Mar 2025 13:06:15 +0000
Message-ID: <386706.rc1977489543@nixpkgs.nixlore.dev>
In-Reply-To: <386706.patch.8ba830c8bc18@nixpkgs.nixlore.dev>
References: <386706@nixpkgs.nixlore.dev> <386706.patch.8ba830c8bc18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386706#discussion_r1977489543
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitlab/default.nix b/pkgs/applications/version-management/gitlab/default.nix
> @@ -200,6 +200,11 @@ let
>        patchShebangs node_modules/
>        patchShebangs scripts/frontend/
>  
> +      # TODO: Try to remove --ignore-scripts
> +      cd node_modules/vue-demi

Could you use `pushd` and `popd`?
