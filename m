From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libpng
Date: Mon, 05 Feb 2024 22:47:51 +0000
Message-ID: <278130.c1928434999@nixpkgs.nixlore.dev>
In-Reply-To: <278130@nixpkgs.nixlore.dev>
References: <278130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278130#issuecomment-1928434999
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out that `xz` is killed by `SIGPIPE` for some reason, making the unpack hook fail.

It can also be worked around keeping the `tar.xz` archive by decompressing into a file before untaring: (https://github.com/NixOS/nixpkgs/pull/286579/files, https://github.com/zeuner/nixpkgs/blob/xz-unpack-issue-workaround/pkgs/development/libraries/libpng/setup-xz-workaround.sh#L1051).
