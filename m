From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] binutils: 2.40 -> 2.41
Date: Thu, 25 Jan 2024 10:36:14 +0000
Message-ID: <283732.c1909865816@nixpkgs.nixlore.dev>
In-Reply-To: <283732@nixpkgs.nixlore.dev>
References: <283732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283732#issuecomment-1909865816
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Converting to draft as ideally we would need a hydra jobset for this run: the expected fallout is

- [x] ffmpeg version before version 6: applied backports
- [x] packages that bundle `ffmpeg`
  * [x] `avidemux`: applied `ffmpeg` backport
  * [x] `mythtv`: applied `ffmpeg` backport
  * [x] `kodi`: applied `ffmpeg` backport
- [x] low-level tools like boot loaders and CPU burners: `OVMF` builds fine
- [x] one llvm gold test if crashing bintutils: backported `binutils` upstream patch

 I would expect the breakage list around ~20 packages. We'll need to find those before the merge.
