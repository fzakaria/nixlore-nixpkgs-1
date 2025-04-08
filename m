From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: fails to launch on macOS Sequoia 15.4
Date: Tue, 08 Apr 2025 12:05:48 +0000
Message-ID: <395169.c2786216331@nixpkgs.nixlore.dev>
In-Reply-To: <395169@nixpkgs.nixlore.dev>
References: <395169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395169#issuecomment-2786216331
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Darwin stdenv sets `NIX_DONT_SET_RPATH` for build and host platforms. It doesn’t set it for target platforms due to https://github.com/NixOS/nixpkgs/commit/1810b522d7c69fbc67f05aed4183aa53afffecfd (because it was causing rebuilds for every different target even for native build inputs). I don’t know whether that’s responsible for this issue, but I doubt it.

> Did a little bit of digging here. There's no such issue with `libgccjit` in Homebrew, so I think that rules out a problem with gcc's own makefiles.

The duplicate rpath (`@loader_path`) isn’t set by the Nix builder. I’m pretty sure it comes from GCC’s build system (or is a product of how the builder in nixpkgs invokes it).
