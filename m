From: "nyanmisaka" <nyanmisaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jellyfin hardware acceleration crashes after update
Date: Tue, 03 Dec 2024 15:14:53 +0000
Message-ID: <356535.c2514848566@nixpkgs.nixlore.dev>
In-Reply-To: <356535@nixpkgs.nixlore.dev>
References: <356535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356535#issuecomment-2514848566
X-GitHub-Login: nyanmisaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My suggestion is to wait for the next release of intel compute-runtime and switch to depend on `libigc2`. Then add a `-legacy` package for legacy hardware and depend on legacy `libigc1`. This way there will be no dependency conflicts.

https://github.com/intel/compute-runtime/issues/770
https://github.com/intel/intel-graphics-compiler/releases/tag/v2.1.12

BTW the OpenCL runtime is only used for tonemapping in Jellyfin, it has nothing to do with subtitles.
