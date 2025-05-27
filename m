From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stalwart-mail: build against system jemalloc [second try]
Date: Tue, 27 May 2025 09:35:02 +0000
Message-ID: <411265.rc2108716573@nixpkgs.nixlore.dev>
In-Reply-To: <411265.patch.0e8dd7e17552@nixpkgs.nixlore.dev>
References: <411265@nixpkgs.nixlore.dev> <411265.patch.0e8dd7e17552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411265#discussion_r2108716573
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart-mail/package.nix b/pkgs/by-name/st/stalwart-mail/package.nix
> @@ -18,6 +19,9 @@
>    stalwartEnterprise ? false,
>  }:
>  
> +let
> +  rocksdbJemalloc = rocksdb.override { enableJemalloc = true; };

I believe you should update the `rocksdb` in `passthru` with `rocksdbJemalloc`
