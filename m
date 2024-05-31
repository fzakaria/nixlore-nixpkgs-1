From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] meson: add patch to find boost via pkg-config
Date: Fri, 31 May 2024 09:45:55 +0000
Message-ID: <315998.rc1622102931@nixpkgs.nixlore.dev>
In-Reply-To: <315998.patch.85d021773521@nixpkgs.nixlore.dev>
References: <315998@nixpkgs.nixlore.dev> <315998.patch.85d021773521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315998#discussion_r1622102931
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meson/package.nix b/pkgs/by-name/me/meson/package.nix
> @@ -63,6 +64,14 @@ python3.pkgs.buildPythonApplication rec {
>      # https://github.com/NixOS/nixpkgs/issues/86131#issuecomment-711051774
>      ./005-boost-Do-not-add-system-paths-on-nix.patch
>  
> +    # https://github.com/NixOS/nixpkgs/issues/86131
> +    # upstream PR: https://github.com/mesonbuild/meson/pull/13272
> +    (fetchpatch {
> +      name = "find-boost-pkg-config.patch";
> +      url = "https://github.com/mesonbuild/meson/commit/f0eda0346b2b936e4ef795f3a82733d6711b18fb.patch";

URLs for unmerged commits are not stable — if you rebase the patch this commit will be garbage collected and not exist, so for longevity this sort of patch needs to be vendored.
