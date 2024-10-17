From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkvtoolnix: fix build by backporting patch
Date: Thu, 17 Oct 2024 16:29:56 +0000
Message-ID: <349297.rc1805084903@nixpkgs.nixlore.dev>
In-Reply-To: <349297.patch.f0dce5f0ba46@nixpkgs.nixlore.dev>
References: <349297@nixpkgs.nixlore.dev> <349297.patch.f0dce5f0ba46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349297#discussion_r1805084903
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mkvtoolnix/default.nix b/pkgs/applications/video/mkvtoolnix/default.nix
> @@ -58,6 +59,13 @@ stdenv.mkDerivation rec {
>      hash = "sha256-UU57ZgH1sxCXspwfKXScw08aJYiv+k526U8q8N1tA+4=";
>    };
>  
> +  patches = [
> +    (fetchpatch2 {
> +      url = "https://gitlab.com/mbunkus/mkvtoolnix/-/commit/fc83003f541ac690fe308c3f4ac36e62814a40db.diff";

Can you use `.patch` instead of `.diff`?
