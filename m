From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use pkgconf as our pkg-config implementation
Date: Mon, 12 Aug 2024 18:12:09 +0000
Message-ID: <334195.c2284632012@nixpkgs.nixlore.dev>
In-Reply-To: <334195@nixpkgs.nixlore.dev>
References: <334195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334195#issuecomment-2284632012
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @reckenrode will be using pkgconf in the Darwin SDK rework because of build issues with pkg-config’s vendored GLib, so the problems here are not just theoretical. I think we should strongly consider moving wholesale to pkgconf.

One thing I’d like to clarify is that it’s used only in the bootstrap. The final package set will have whatever pkg-config implementation is used by default in nixpkgs.

The problem for Darwin is that pkg-config bundles its own glib, which fails to build in the new bootstrap because it needs `arpa/nameser.h`, which is provided by libresolv, which is built with Meson, which depends on pkg-config. I need to break the chain of circular dependencies somewhere, which I did by making pkgconf the top-level pkg-config in the bootstrap.

(For those who are not aware, it’s such a hassle dealing with xcbuild to build source release packages that it’s easier/faster to reimplement their build systems using Meson. I chose Meson because it is easy to use and readable.)
