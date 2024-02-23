From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qemu: not reproducible
Date: Fri, 23 Feb 2024 13:59:43 +0000
Message-ID: <276440.c1961375951@nixpkgs.nixlore.dev>
In-Reply-To: <276440@nixpkgs.nixlore.dev>
References: <276440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276440#issuecomment-1961375951
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed the title to `qemu` since while we encountered this problem with `qemu-host-cpu-only`, it seems like a general problem for all qemu variants.

Indeed `system/images.html` and in `system/qemu-block-drivers.html` both contain the same headings.

So there are three (maybe four?) things to improve here, either of which would fix the reproducibility of the Gnome ISO runtime closure:

* In qemu: avoid duplicating this documentation https://gitlab.com/qemu-project/qemu/-/issues/2190
* In sphinx: deterministically generate the index https://github.com/sphinx-doc/sphinx/issues/12001
* In nixpkgs: don't include docs in the `out` output of the `qemu` packages https://github.com/NixOS/nixpkgs/issues/290890
* In r13y: I'm sceptical if the r13y script is correctly inferring that `qemu-host-cpu-only` is a run-time dependency of the gnome iso, https://codeberg.org/raboof/nix-reproducible-builds-report/issues/4
