From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CDI: Add `mount-nvidia-binaries` and `mount-nvidia-docker-1-directories` options
Date: Sat, 24 Feb 2024 10:42:20 +0000
Message-ID: <290979.c1962324812@nixpkgs.nixlore.dev>
In-Reply-To: <290979@nixpkgs.nixlore.dev>
References: <290979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290979#issuecomment-1962324812
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>      No, if the code in the container does a dlopen it's already on its own. Only LD_LIBRARY_PATH will matter.

No, `dlopen` is handled by the dynamic loader, which follows exactly the same logic as `DT_NEEDED`: it'll see if the library is already loaded (e.g. by `LD_PRELOAD`), it'll consult `LD_LIBRARY_PATH`, it'll consult `DT_RUNPATH` of the calling process, it'll consult the `ld.so.cache`s
