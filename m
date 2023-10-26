From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: enable multithreading for `xz` decompression
Date: Thu, 26 Oct 2023 09:11:05 +0000
Message-ID: <263446.c1780719001@nixpkgs.nixlore.dev>
In-Reply-To: <263446@nixpkgs.nixlore.dev>
References: <263446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263446#issuecomment-1780719001
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think `xz` can automatically use multiple threads for *de*compression. Compression can be multithreaded, but decompression is multithreaded only if the archive was specially prepared for this.

You phrase this like there is some extremely obscure and hidden option needed when compressing needed, that no one uses.
The chromium tarball certainly is able to decompress multi-threaded, and I would be very much surprised if similarly big tarballs don't do the same.
Especially considering, that this significantly speeds up compression as well -- because, oh well, multi-threading.

Additionally, there is, from what I can tell, no penalty if you pass a non-multi-threaded tarball to `xz` in multi-threaded mode. Instead of crashing or doing something unwanted, `xz` will simply fall back to the single-threaded mode.


> I carry the following patch locally to `chromium` for exactly this reason:

I've been told you don't use `cache.nixos.org`.
Your patch won't work on `hydra.nixos.org`, due to its current output limit of 3 GB.
Your approach will shoot over that by more than 10 times.

Furthermore, your patch no longer works, due to recent changes.
See #261285.

Running `xz` in multi-threaded-mode does however increase memory usage while decompressing, compared to single-threaded-mode.
