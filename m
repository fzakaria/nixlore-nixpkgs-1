From: "simonzkl" <simonzkl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: fix rarely occurring tar.xz decompression issues
Date: Tue, 13 Feb 2024 16:10:11 +0000
Message-ID: <286721.rc1488169839@nixpkgs.nixlore.dev>
In-Reply-To: <286721.rc1487118686@nixpkgs.nixlore.dev>
References: <286721@nixpkgs.nixlore.dev> <286721.rc1487118686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286721#discussion_r1488169839
X-GitHub-Login: simonzkl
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

I was wondering why we don't just use `tar` directly. Seems weird not being able to rely on it in a reproducible environment. I think it makes sense to keep the change minimal at least for `staging-23.11` though.
