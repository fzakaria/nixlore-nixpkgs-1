From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-auth: init at 3.1.1
Date: Tue, 20 Aug 2024 10:32:42 +0000
Message-ID: <333514.rc1723088144@nixpkgs.nixlore.dev>
In-Reply-To: <333514.patch.89162a75ab2c@nixpkgs.nixlore.dev>
References: <333514@nixpkgs.nixlore.dev> <333514.patch.89162a75ab2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333514#discussion_r1723088144
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/ente-auth/package.nix b/pkgs/by-name/en/ente-auth/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +appimageTools.wrapType2 {
> +  inherit pname version src;
> +  extraPkgs = pkgs: [
> +    pkgs.libepoxy
> +    pkgs.brotli
> +  ];
> +
> +  meta = {

Missing `platforms = [ "x86_64-linux" ];` (as the provided appimage only supports x86_64-linux)
