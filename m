From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp: fix compilation with Rust 1.80
Date: Fri, 09 Aug 2024 20:27:03 +0000
Message-ID: <333522.rc1712154883@nixpkgs.nixlore.dev>
In-Reply-To: <333522.patch.ce529106b6f3@nixpkgs.nixlore.dev>
References: <333522@nixpkgs.nixlore.dev> <333522.patch.ce529106b6f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333522#discussion_r1712154883
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/warp/default.nix b/pkgs/applications/networking/warp/default.nix
> @@ -33,14 +34,23 @@ stdenv.mkDerivation rec {
>      hash = "sha256-GRxZ3y1PdJpBDnGCfmOmZgN8n1aaYf9IhyszRwo3MjQ=";
>    };
>  
> +  patches = [
> +    # https://gitlab.gnome.org/World/warp/-/merge_requests/74
> +    (fetchpatch2 {
> +      name = "rust-1.80-compat.patch";
> +      url = "https://gitlab.gnome.org/World/warp/-/commit/32649fa6c08980079fed22fe962329497ceb1974.patch";

Since the MR is unmerged, I think we need to include this patch in Nixpkgs, in case e.g. the MR gets force pushed and GitLab GCs thet commit.  Fortunately it's not very big.
