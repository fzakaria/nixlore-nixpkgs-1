From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modifypatch: init
Date: Tue, 24 Sep 2024 20:37:31 +0000
Message-ID: <340845.rc1774063893@nixpkgs.nixlore.dev>
In-Reply-To: <340845.rc1751156472@nixpkgs.nixlore.dev>
References: <340845@nixpkgs.nixlore.dev> <340845.rc1751156472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340845#discussion_r1774063893
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/modifypatchscript/package.nix b/pkgs/by-name/mo/modifypatchscript/package.nix

If I were to translate it to Python, I would also want to cut out all the weird Bash-isms, some of which are very subtle -- lots of `sort` and `sed` magic going on.

If I were to translate it, I would want to be able to use it outside of Nixpkgs, so I would really want it to be a statically linked Rust binary, and I wouldn't want it to depend on having `patchutils` installed, so I would have to find some equivalent library... it all starts to balloon into a lot of work for what I intended to be a fairly modest reorganization here.

I don't want to sign up for that, I just want the `fetchpatch` behavior to be available for vendored patches.
