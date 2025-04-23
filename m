From: "dukc" <dukc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `ldc` and all other Dlang programs: SIGSEGV on macOS 15.4 (fixed upstream; released as beta, but see notes)
Date: Wed, 23 Apr 2025 12:02:56 +0000
Message-ID: <398443.c2824058375@nixpkgs.nixlore.dev>
In-Reply-To: <398443@nixpkgs.nixlore.dev>
References: <398443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398443#issuecomment-2824058375
X-GitHub-Login: dukc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, yesterday I thought this war a pull request waiting for a review, but it is an issue instead. Well, I can still offer some insight.

Downgrading is an option to consider, at [dlang.nix](https://github.com/petarkirov/dlang.nix), we use 1.25.0 anyway. This is because the default bootstrap compiler of dmd, which shares most of the D code with LDC, [is 2.095.0](https://github.com/dlang/dmd/blob/bdd45686de74cad5986694810a360b4deae18f3d/compiler/src/build.d#L1290), which is the dmd equivalent to ldc 1.25.0.

On the other hand, part of the motivation in doing this is so that we can compile older LDC/DMD versions using a common bootstrap compiler, which may or may not be what other maintainers here want. I know @lionello [wants it to some extent](https://github.com/NixOS/nixpkgs/pull/127932#discussion_r694052350) but cant speak for others.

> Probably affects aarch64-darwin, though.

DMD is currently x86-only. Walter Bright is working to [change this](https://forum.dlang.org/thread/vsl1t4$27ju$1@digitalmars.com), but for now we don't need to worry about that.

And lastly, thanks for hunting the relevant upstream fixes. Updating the flake at dlang.nix has been failing for a good time now, at least we now know what patches to add both here and there.
