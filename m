From: "brsvh" <brsvh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] parinfer-rust-emacs: init at 0.4.6
Date: Sun, 09 Jun 2024 11:24:02 +0000
Message-ID: <310468.c2156452056@nixpkgs.nixlore.dev>
In-Reply-To: <310468@nixpkgs.nixlore.dev>
References: <310468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310468#issuecomment-2156452056
X-GitHub-Login: brsvh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `emacsPackages.parinfer-rust-mode` expects the library file to have the extension `.so`, but the rust toolchain compiles dynamic libraries with the extension `.dylib`.

The problem you said stems from here.

https://github.com/justinbarclay/parinfer-rust-mode/blob/32559238058d0a5dc874d63b6d6de6637aacf73f/parinfer-rust-mode.el#L200

 However, it seems that directly set `parinfer-rust-library` to use `.dylib` might solve this problem. 

https://github.com/justinbarclay/parinfer-rust-mode/blob/32559238058d0a5dc874d63b6d6de6637aacf73f/parinfer-rust-mode.el#L215-L216

Have you tried this approach?
