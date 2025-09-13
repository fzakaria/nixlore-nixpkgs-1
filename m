From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: replace fetchpatch with fetchpatch2
Date: Sat, 13 Sep 2025 15:53:04 +0000
Message-ID: <406131.c3288561990@nixpkgs.nixlore.dev>
In-Reply-To: <406131@nixpkgs.nixlore.dev>
References: <406131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406131#issuecomment-3288561990
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a bad idea and we should revert it – `fetchpatch2` is significantly less reproducible for forge patches in practice because it fails to filter out `index …` lines. See:

* https://github.com/NixOS/nixpkgs/issues/266556
* https://github.com/NixOS/nixpkgs/issues/257446

Unfortunately the bump was a bit of a failed experiment. It is useful with `?full_index=1` on GitHub when there are file renames involved, but for GitHub it’s about as reproducible as a `fetchurl`.

We will probably [need a `fetchpatch3`](https://github.com/NixOS/nixpkgs/issues/32084#issuecomment-3237594803) ultimately, but adding more uses of `fetchpatch2` if they’re not required will just cause more migration pain and reproducibility issues until then.

cc @pbsds @Artturin
