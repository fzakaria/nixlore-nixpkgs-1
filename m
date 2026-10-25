From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_cc-wrapper:_use_64=E2=80=90bit_file_and_time_ty?= =?utf-8?q?pes_on_32=E2=80=90bit_platforms?=
Date: Sun, 25 Oct 2026 02:02:31 +0000
Message-ID: <420063.c6392239044@nixpkgs.nixlore.dev>
In-Reply-To: <420063@nixpkgs.nixlore.dev>
References: <420063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420063#issuecomment-6392239044
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i do wonder about the ABI angle. did we see much breakage in the pkgsi686Linux set when glibc removed `crypt` (2-3 years ago, 2.38/2.39 releases)? i'd expect less impact than changing bit widths, but maybe still informative.

but also, Steam is evidently able to run 32 bit programs on 64-bit systems -- _even those with inodes > 2^32_ -- today, even as we ship a pkgsi686Linux.glibc which generally _can't_. unless there are bug reports around Steam on NixOS which i don't know about here. so it may be that fewer vendors are relying on these ABIs than we'd expect, _because_ the default 32-bit impls are faulty, and they route around those inferfaces instead.

anyway, what are the realistic way to advance things here? just cherry-pick this PR and just see what/if anything breaks? if so what applications to check: Steam, and ... ?
