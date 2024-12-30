From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: 2.4.11 -> 2.5.0
Date: Mon, 30 Dec 2024 18:12:51 +0000
Message-ID: <369210.c2565781283@nixpkgs.nixlore.dev>
In-Reply-To: <369210@nixpkgs.nixlore.dev>
References: <369210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369210#issuecomment-2565781283
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure how to proceed with stumpwm changes suggested in: [[link]](https://github.com/NixOS/nixpkgs/pull/360320#issuecomment-2526365767). I have some questions:

1. Should we use the same version of stumpwm for the _binary_ (elf file -> `pkgs.stumpwm`) and _development_ (fasl+sources ->`sbcl.pkgs.stumpwm-unwrapped`) packages?
2. Should the version be the one from the latest Quicklisp release, or the latest upstream stable release?

Maybe a separate `pkgs.stumpwm.dev` output would be suitable? What to do about `sbcl.pkgs.stumpwm-unwrapped` in that case? Alias it to that `dev` output, or leave it at the Quicklisp version?

(Does that require another change to the way lisp packages are built? Currently all output files are directly in `$out`. To make it work with `nix profile install`, should they be in `$out/share/common-lisp/` or similar?
