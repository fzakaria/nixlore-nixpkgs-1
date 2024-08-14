From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak: support cross compilation
Date: Wed, 14 Aug 2024 21:39:52 +0000
Message-ID: <334324.c2289960336@nixpkgs.nixlore.dev>
In-Reply-To: <334324@nixpkgs.nixlore.dev>
References: <334324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334324#issuecomment-2289960336
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please set strictDeps.

@SuperSandro2000 take a look at the commit i just pushed here and let me know if you think it's an improvement or not. `gtk-doc` functions as a library (the binary is linked against it), but it's also a build-time process (`gtkdocize` for the build architecture is used to execute the linked-for-the-host binary and extract the docs from it). so, `strictDeps` requires `gtk-doc` to be both in `nativeBuildInputs` (where it already is) _and_ in `buildInputs`. i think that's technically correct (?), but is enforcing that _helpful_?

FWIW the 1.15.x branch of flatpak migrates to meson, which usually means these things will simplify, but i think that won't be released still for several months.
