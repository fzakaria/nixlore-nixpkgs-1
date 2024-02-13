From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: fix rarely occurring tar.xz decompression issues
Date: Tue, 13 Feb 2024 19:14:47 +0000
Message-ID: <286721.rc1488454960@nixpkgs.nixlore.dev>
In-Reply-To: <286721.rc1487118686@nixpkgs.nixlore.dev>
References: <286721@nixpkgs.nixlore.dev> <286721.rc1487118686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286721#discussion_r1488454960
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

@zeuner I can't comment on the issue, since I've never experienced it. So please don't let my comment block this PR.

It would be good if @edolstra could comment. My guess is that historically there were BSD tar and GNU tar and they probably differed in behaviors. It would  be good if we could give it an other try ( maybe in different PR )
