From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: 18.2.4 -> 19.2.0
Date: Tue, 08 Oct 2024 11:35:55 +0000
Message-ID: <344993.rc1791709782@nixpkgs.nixlore.dev>
In-Reply-To: <344993.patch.7ee755683d01@nixpkgs.nixlore.dev>
References: <344993@nixpkgs.nixlore.dev> <344993.patch.7ee755683d01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344993#discussion_r1791709782
X-GitHub-Login: benaryorg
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

Non-blocking and just a ~~small~~ note: given that Filestore is [declared unsupported in Reef onwards](https://docs.ceph.com/en/squid/rados/configuration/filestore-config-ref/), this has prompted me to draft up an issue to discuss what to do with Filestore in the future. I would gravitate towards adding a `withFilestore` flag to the Ceph build defaulting to true, that users can explicitly set to true so that at least in the future maintainers aren't faced with "should we drop this" if something breaks, rather than at least having a toggle for fully supporting a Bluestore build and supporting Filestore as a best-effort thing or at least providing a way to fail gracefully for those who opted in to that flag so that their version of Ceph doesn't go from supporting Filestore to not supporting it, rather than throwing a build failure or something, preventing from accidentally upgrading to a version that doesn't support their storage backend.

I'm all in favour for getting 19.2.0 merged for the 24.11 window, but if we could squeeze something like this in here it would probably be nice (since it could be announced in the release notes ahead of time, who knows *when* issues arise).
As said I have an issue drafted out for discussing this properly and moving it out of the context of the Squid release, and since any such change would likely be non-breaking there's still a large enough window for getting something prepared in 24.11 (even if it's just a reminder in the release note).
