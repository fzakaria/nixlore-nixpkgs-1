From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] avidemux: fix build against x265 4.1
Date: Wed, 12 Feb 2025 02:38:25 +0000
Message-ID: <376912.rc1951893956@nixpkgs.nixlore.dev>
In-Reply-To: <376912.rc1948110857@nixpkgs.nixlore.dev>
References: <376912@nixpkgs.nixlore.dev> <376912.rc1948110857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376912#discussion_r1951893956
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/av/avidemux/package.nix b/pkgs/by-name/av/avidemux/package.nix
> @@ -48,7 +46,7 @@
>    withPlugins ? true,
>  }:
>  
> -assert withQT -> qttools != null && qtbase != null;
> +assert withQT -> libsForQt5.qttools != null && libsForQt5.qtbase != null;

I don't think it's needed anymore as we don't override it in this way.
