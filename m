From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waypipe: 0.8.6 -> 0.9.0
Date: Sun, 17 Mar 2024 11:01:48 +0000
Message-ID: <296538.c2002408665@nixpkgs.nixlore.dev>
In-Reply-To: <296538@nixpkgs.nixlore.dev>
References: <296538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296538#issuecomment-2002408665
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the release notes (just as a heads up):
> This release makes a partially backwards incompatible change: in ae29eb4e, it enables LZ4 compression _by default_. This may lead to "Lz4 decompression failed" errors when connecting a pre-v0.8.2 `waypipe server` instance to a v0.9.0 `waypipe client`. Explicitly passing the `--compress lz4` flag to `waypipe ssh` should fix this, by ensuring that both ends of the connection try the same compression type. Version 0.8.2 was released in Nov 2021, so older versions should by now be uncommon.This release makes a partially backwards incompatible change: in [ae29eb4e](https://github.com/mstoeckl/waypipe/-/commit/ae29eb4e917bfe9315755bf8dbb634b6dc1f690a), it enables LZ4 compression by default. This may lead to "Lz4 decompression failed" errors when connecting a pre-v0.8.2 waypipe server instance to a v0.9.0 waypipe client. Explicitly passing the --compress lz4 flag to waypipe ssh should fix this, by ensuring that both ends of the connection try the same compression type. Version 0.8.2 was released in Nov 2021, so older versions should by now be uncommon.

This might cause some surprises for users but there's nothing we can really do about it anyway.
Other than that this likely shouldn't cause any trouble.

This package needs a new maintainer though as I'm not using it anymore.
