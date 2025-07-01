From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yt-dlp: use fetchFromGitHub, use `nix-update-script`, generate manpages with pandoc
Date: Tue, 01 Jul 2025 12:32:48 +0000
Message-ID: <421372.rc2177490995@nixpkgs.nixlore.dev>
In-Reply-To: <421372.patch.182bc1e5f931@nixpkgs.nixlore.dev>
References: <421372@nixpkgs.nixlore.dev> <421372.patch.182bc1e5f931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421372#discussion_r2177490995
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yt/yt-dlp/package.nix b/pkgs/by-name/yt/yt-dlp/package.nix
> @@ -79,10 +80,7 @@ python3Packages.buildPythonApplication rec {
> [...]
> -  passthru.updateScript = [
> -    update-python-libraries
> -    (toString ./.)
> -  ];
> +  passthru.updateScript = nix-update-script { };
>  
>    meta = with lib; {
>      homepage = "https://github.com/yt-dlp/yt-dlp/";

meta.changelog is now probably wrong
