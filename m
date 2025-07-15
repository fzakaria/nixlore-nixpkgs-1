From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchtor: init
Date: Tue, 15 Jul 2025 17:27:15 +0000
Message-ID: <414912.rc2208128660@nixpkgs.nixlore.dev>
In-Reply-To: <414912.patch.41eaa7455ba6@nixpkgs.nixlore.dev>
References: <414912@nixpkgs.nixlore.dev> <414912.patch.41eaa7455ba6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414912#discussion_r2208128660
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchtor/builder.sh b/pkgs/build-support/fetchtor/builder.sh
> @@ -0,0 +1,14 @@
> +torSocket=$NIX_BUILD_TOP/.tor.sock
> +torPort=unix:$torSocket

This relies on the build directory being short enough to avoid path-length issues for UNIX domain sockets. I think it'll be fine.
