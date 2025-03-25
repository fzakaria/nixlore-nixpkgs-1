From: "AmazinAxel" <AmazinAxel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plasticity: fix build
Date: Tue, 25 Mar 2025 16:06:01 +0000
Message-ID: <384389.rc2012448978@nixpkgs.nixlore.dev>
In-Reply-To: <384389.rc2009046744@nixpkgs.nixlore.dev>
References: <384389@nixpkgs.nixlore.dev> <384389.rc2009046744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384389#discussion_r2012448978
X-GitHub-Login: AmazinAxel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plasticity/package.nix b/pkgs/by-name/pl/plasticity/package.nix
> @@ -43,6 +43,9 @@ stdenv.mkDerivation rec {
>  
>    passthru.updateScript = ./update.sh;
>  
> +  # Workaround: otherwise the build fails with broken symlinks
> +  dontCheckForBrokenSymlinks = true;

This is a much better solution - thanks
