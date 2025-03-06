From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {cfitsio,libvmaf}: fix cross build for FreeBSD
Date: Thu, 06 Mar 2025 07:02:41 +0000
Message-ID: <387505.c2702987657@nixpkgs.nixlore.dev>
In-Reply-To: <387505@nixpkgs.nixlore.dev>
References: <387505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387505#issuecomment-2702987657
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tossing in an extremely similar diff for libvmaf, which we have to patch to XOPEN_SOURCE=700 in order to get strnlen (?????). For the record, the causation is `XOPEN_SOURCE >= 700` -> `POSIX_C_SOURCE = 200809`, and gethostbyname is guarded by `#if __BSD_VISIBLE || (__POSIX_VISIBLE && __POSIX_VISIBLE <= 200112)`.
