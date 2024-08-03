From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.pymupdf
Date: Sat, 03 Aug 2024 08:45:53 +0000
Message-ID: <331934.c2266642261@nixpkgs.nixlore.dev>
In-Reply-To: <331934@nixpkgs.nixlore.dev>
References: <331934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331934#issuecomment-2266642261
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Hydra:
https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.python312Packages.pymupdf.x86_64-linux
https://hydra.nixos.org/build/267693093

Build failed because `mupdf-cxx` did not build on `x86_64-linux` and `aarch64-linux` (both darwin targets are okay).

`mupdf` itself is green:
https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.mupdf.x86_64-linux
https://hydra.nixos.org/build/267654619

I assume the issue is related to things `pymudpf` does to generate `mupdf-cxx`.
And based on this upstream issue:
https://github.com/pymupdf/PyMuPDF/issues/3279
is probably related to recent update to `clang_18` and fixed on version `1.24.0` (which may need some updated version of `mupdf` too).

---

PS: You need to ping `pymupdf` maintainers in "Notify maintainers" for them to notice it:
@teto
