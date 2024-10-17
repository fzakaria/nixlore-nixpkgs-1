From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkvtoolnix: fix build by backporting patch
Date: Thu, 17 Oct 2024 16:36:00 +0000
Message-ID: <349297.rc1805091924@nixpkgs.nixlore.dev>
In-Reply-To: <349297.rc1805084903@nixpkgs.nixlore.dev>
References: <349297@nixpkgs.nixlore.dev> <349297.rc1805084903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349297#discussion_r1805091924
X-GitHub-Login: amarshall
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

Downside is that GitLab patches do not include the full SHAs, and so may change unexpectedly, breaking the `hash`. See https://forum.gitlab.com/t/patches-with-full-index/29313. Unlike with GitHub, I don’t know a way to make patches have `--full-index` on GitLab.
