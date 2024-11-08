From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phash: compilation fixes
Date: Fri, 08 Nov 2024 08:53:25 +0000
Message-ID: <354135.rc1833956403@nixpkgs.nixlore.dev>
In-Reply-To: <354135@nixpkgs.nixlore.dev>
References: <354135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354135#discussion_r1833956403
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/phash/default.nix b/pkgs/development/libraries/phash/default.nix
> @@ -24,6 +24,15 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-frISiZ89ei7XfI5F2nJJehfQZsk0Mlb4n91q/AiZ2vA=";
>    };
>  
> +  NIX_LDFLAGS = "-lfftw3_threads";
> +
> +  patches = [
> +    (fetchpatch {

1. Please add comment like `# Add proper pthread return value to fix build`
2. Seems like this is not merged, better to put patch file here because you may be required to force push
