From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix Xf86videointel driver immediate crash on NixOS (Mesa Patch Backport)
Date: Thu, 27 Feb 2025 17:14:54 +0000
Message-ID: <378393.c2688604192@nixpkgs.nixlore.dev>
In-Reply-To: <378393@nixpkgs.nixlore.dev>
References: <378393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378393#issuecomment-2688604192
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anyway, log for reference:
<pre>
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/mca3plkvl1f0s2f1ajay7x8vics3yl23-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/2fzz1gydljpzr00kai0q2lysnaw3k6cp-use_crocus_and_iris.patch
patching file src/uxa/intel_dri.c
patching file src/sna/sna_dri2.c
Hunk #1 succeeded at 3709 (offset 2 lines).
Running phase: autoreconfPhase
@nix { "action": "setPhase", "phase": "autoreconfPhase" }
autoreconf: export WARNINGS=
autoreconf: Entering directory '.'
autoreconf: configure.ac: not using Gettext
autoreconf: running: aclocal --force -I m4
configure.ac:38: error: must install xorg-macros 1.8 or later before running autoconf/autogen.
  Hint: either install from source, git://anongit.freedesktop.org/xorg/util/macros or,
  depending on you distribution, try package 'xutils-dev' or 'xorg-x11-util-macros'
configure.ac:38: the top level
autom4te: error: /nix/store/v9ck7wksinqk161hgclbf16g3c8lc46z-gnum4-1.4.19/bin/m4 failed with exit status: 1
aclocal: error: /nix/store/m9qpqr7m6ik1szwlrnk2sjw7x7k0rdbg-autoconf-2.72/bin/autom4te failed with exit status: 1
autoreconf: error: aclocal failed with exit status: 1
