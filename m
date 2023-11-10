From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] encfs,grass,mayavi,aggdraw,vorbis-tools: fix builds on staging-next
Date: Fri, 10 Nov 2023 17:56:22 +0000
Message-ID: <266681.rc1389711615@nixpkgs.nixlore.dev>
In-Reply-To: <266681.rc1389698667@nixpkgs.nixlore.dev>
References: <266681@nixpkgs.nixlore.dev> <266681.rc1389698667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266681#discussion_r1389711615
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/grass/clang-integer-conversion.patch b/pkgs/applications/gis/grass/clang-integer-conversion.patch
> @@ -0,0 +1,21 @@
> +diff -ur a/db/drivers/mysql/db.c b/db/drivers/mysql/db.c

I wrote it. I didn’t see anything upstream about a fix. I’m not sure how this is expected to work considering that the MySQL API expects an `unsigned int` not a string.

The patch isn’t upstreamed because it makes no attempt at fixing the issue portably. I think `strtonum` is available on Linux and other BSDs, but I don’t know about other platforms supported by GRASS. It would also bump the minimum required Darwin version to 11.0, which may not be acceptable. I went with `strtonum` because the alternatives are difficult or impossible to use safely.
