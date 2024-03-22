From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vendor-reset: apply patch to fix build for linux 6.8
Date: Fri, 22 Mar 2024 16:08:29 +0000
Message-ID: <297520.rc1535831468@nixpkgs.nixlore.dev>
In-Reply-To: <297520.patch.cce44ea005fb@nixpkgs.nixlore.dev>
References: <297520@nixpkgs.nixlore.dev> <297520.patch.cce44ea005fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297520#discussion_r1535831468
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/vendor-reset/default.nix b/pkgs/os-specific/linux/vendor-reset/default.nix
> @@ -18,6 +18,12 @@ stdenv.mkDerivation rec {
>        url = "https://github.com/gnif/vendor-reset/commit/5bbffcd6fee5348e8808bdbfcb5b21d455b02f55.patch";
>        sha256 = "sha256-L1QxVpcZAVYiaMFCBfL2EJgeMyOR8sDa1UqF1QB3bns=";
>      })
> +    # Fix build with Linux 6.8+
> +    # https://github.com/gnif/vendor-reset/pull/77
> +    (fetchpatch {

PRs can be force pushed at any time, which can make commits that are just on PR branches go away.  For longevity, it's best to vendor patches that haven't been merged yet (or just wait for the merge).
