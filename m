From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lspce: 1.0.0-unstable-2024-02-03 -> 1.1.0-unstable-2024-07-13
Date: Sun, 14 Jul 2024 14:47:14 +0000
Message-ID: <326981.c2227374622@nixpkgs.nixlore.dev>
In-Reply-To: <326981@nixpkgs.nixlore.dev>
References: <326981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326981#issuecomment-2227374622
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The old way of packaging makes more sense to me because lspce is an Emacs package which uses a dynamic module.

Hum, in a certain sense I agree. This package is not really useful outside Emacs.

However, the hardest work is made by Rust toolchain, while the Emacs part looks like a wrapper.
Indeed the modules can be built without any interference from Emacs ecosystem.
Further, technically the Emacs part depends on the Rust part.

Because of it I reworked the package this way: a Rust package with an Emacs companion package as passthru.
