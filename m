From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: refactor package definitions
Date: Sun, 29 Jun 2025 17:38:25 +0000
Message-ID: <421029.rc2173841495@nixpkgs.nixlore.dev>
In-Reply-To: <421029.patch.6c713a611486@nixpkgs.nixlore.dev>
References: <421029@nixpkgs.nixlore.dev> <421029.patch.6c713a611486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421029#discussion_r2173841495
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_2/_2048-in-terminal/package.nix b/pkgs/by-name/_2/_2048-in-terminal/package.nix
> @@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
>    installFlags = [ "PREFIX=$(out)" ];
>  
>    meta = {
> -    inherit (src.meta) homepage;
> +    homepage = "https://github.com/alewmoose/2048-in-terminal";

Why? This is worse, imho. `fetchFromGitHub` exposes `.meta.homepage`? That's **great** and we should use it more instead.
