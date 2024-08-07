From: "DerGuteMoritz" <DerGuteMoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: babashka v1.3.191 breaks when running print-deps --format classpath
Date: Wed, 07 Aug 2024 18:20:52 +0000
Message-ID: <333029.c2274062978@nixpkgs.nixlore.dev>
In-Reply-To: <333029@nixpkgs.nixlore.dev>
References: <333029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333029#issuecomment-2274062978
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So it appears that babashka reads some environmental variable to try to access clojure-tools under the current babashka store path.

This is controlled via `DEPS_CLJ_TOOLS_DIR` which the wrapper script sets a default value pointing to the correct version [here](https://github.com/nixos/nixpkgs/blob/d04953086551086b44b6f3c6b7eeb26294f207da/pkgs/development/interpreters/babashka/wrapped.nix#L38). Do you happen to have that variable set in your environment? FWIW, I don't have it set and `nix run github:nixos/nixpkgs/nixos-unstable#babashka -- print-deps` works for me.

> Is that worth fixing? If so, does anyone have an idea how?

One could instead hardcode the location to the correct one but that would then not allow for providing a different `clojure-tools` version anymore, of course. But I suppose that's a rarely used feature so maybe fine? Thoughts?
