From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: 18.2.4 -> 19.2.0
Date: Tue, 08 Oct 2024 23:18:07 +0000
Message-ID: <344993.rc1792608428@nixpkgs.nixlore.dev>
In-Reply-To: <344993.rc1791709782@nixpkgs.nixlore.dev>
References: <344993@nixpkgs.nixlore.dev> <344993.rc1791709782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344993#discussion_r1792608428
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
> @@ -37,17 +41,22 @@
> [...]
> +, python311 # to get an idea which Python versions are supported by Ceph, see upstream `do_cmake.sh` (see `PYBUILD=` variable)
>  , rdkafka
>  , rocksdb
>  , snappy
> +, openssh
>  , sqlite
>  , utf8proc
> +, xfsprogs

I think the idea is fine but I'm not sure if it's worth it:

Given that FileStore is already deprecated now, I'd be surprised if somebody set `withFilestore = true` after we add it.

If you want to do it anyway, I'll support it.
