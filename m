From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: fix rarely occurring tar.xz decompression issues
Date: Tue, 13 Feb 2024 03:33:47 +0000
Message-ID: <286721.rc1487118686@nixpkgs.nixlore.dev>
In-Reply-To: <286721.patch.11a19109b687@nixpkgs.nixlore.dev>
References: <286721@nixpkgs.nixlore.dev> <286721.patch.11a19109b687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286721#discussion_r1487118686
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -1073,7 +1073,13 @@ _defaultUnpack() {
> [...]
> -                XZ_OPT="--threads=$NIX_BUILD_CORES" xz -d < "$fn" | tar xf - --warning=no-timestamp
> +                # Since tar does not control the decompression, we need to
> +                # disregard the error code from the xz invocation. Otherwise,
> +                # it can happen that tar exits earlier, causing xz to fail
> +                # from a SIGPIPE. Since tar can detect whether the decompressed
> +                # archive was complete, relying on tar is sufficient and more
> +                # robust.
> +                (XZ_OPT="--threads=$NIX_BUILD_CORES" xz -d < "$fn"; true) | tar xf - --warning=no-timestamp

commit 61d0c5d931128e5471c6ed1e31cd0d6a2455fda0
Author: Eelco Dolstra <eelco.dolstra@logicblox.com>
Date:   Thu Jan 19 17:33:33 2012 +0000

    * Don't rely on tar knowing about .xz.

should we revisit and just use tar ?
