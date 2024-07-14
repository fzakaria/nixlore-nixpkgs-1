From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lspce: 1.0.0-unstable-2024-02-03 -> 1.1.0-unstable-2024-07-13
Date: Sun, 14 Jul 2024 16:01:45 +0000
Message-ID: <326981.c2227396083@nixpkgs.nixlore.dev>
In-Reply-To: <326981@nixpkgs.nixlore.dev>
References: <326981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326981#issuecomment-2227396083
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Indeed the modules can be built without any interference from Emacs ecosystem.
> Further, technically the Emacs part depends on the Rust part.

Every Emacs package using a dynamic module [depends on][1] `emacs-module.h` of Emacs to build.  `lspce` builds without explicit need of `emacs-module.h` because its core dependency, the `emacs` crate, [vendors][2] `emacs-module.h`.

[1]: https://www.gnu.org/software/emacs/manual/html_node/elisp/Module-Initialization.html
[2]: https://github.com/ubolonton/emacs-module-rs/commit/cad972872c61ad2b402a309d2c787b5195e0d503
