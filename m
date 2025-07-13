From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang: patch like gcc to mangle store path output by __FILE__
Date: Sun, 13 Jul 2025 15:34:43 +0000
Message-ID: <424844.r3014199284@nixpkgs.nixlore.dev>
In-Reply-To: <424844@nixpkgs.nixlore.dev>
References: <424844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424844#pullrequestreview-3014199284
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The general approach seems like it should work, but as I said on the other PR, I’d really like to see this as a simple addition to the `cc-wrapper` hook, rather than a patch we’ll never be able to upstream.

The only reason a patch was used for GCC was because of the limits on the command‐line arguments, and the activity on the bug tracker there shows that it’s being actively worked on, so we should hopefully be able to drop the GCC patch at some point and use the same logic for both toolchains.

We have a fair number of packages pinning old versions of LLVMs and we have been working on moving Nix‐specific behaviour out of patches (e.g. https://github.com/NixOS/nixpkgs/pull/356162) to keep unwrapped compilers closer to upstream behaviour and reduce the burden of updates.
