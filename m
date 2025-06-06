From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Leverage new top-level `libc` in bootstrap, and simplify
Date: Fri, 06 Jun 2025 19:36:17 +0000
Message-ID: <414573.rc2132811058@nixpkgs.nixlore.dev>
In-Reply-To: <414573.patch.1c6586455c5c@nixpkgs.nixlore.dev>
References: <414573@nixpkgs.nixlore.dev> <414573.patch.1c6586455c5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414573#discussion_r2132811058
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix

I’m not thrilled by the implication that `pkgs.libc` can be changed on Darwin, but if we’re going to do this, shouldn’t the other references to `darwin.libSystem` be replaced by `libc` (except for those propagating it, presumably)?
