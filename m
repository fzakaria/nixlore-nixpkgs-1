From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Leverage new top-level `libc` in bootstrap, and simplify
Date: Sat, 07 Jun 2025 18:43:00 +0000
Message-ID: <414573.rc2134067968@nixpkgs.nixlore.dev>
In-Reply-To: <414573.rc2132811058@nixpkgs.nixlore.dev>
References: <414573@nixpkgs.nixlore.dev> <414573.rc2132811058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414573#discussion_r2134067968
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix

I’ll do a follow up PR to clean up the Darwin bootstrap. Other than the propagation function, it should use `pkgs.libc` for consistency. Otherwise, I worry that at some point in the future the fact that it uses `darwin.libSystem` in some places might be taken to be more significant than it really is.
