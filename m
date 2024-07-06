From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocksdb: add enableLiburing option
Date: Sat, 06 Jul 2024 08:33:57 +0000
Message-ID: <314945.c2211707162@nixpkgs.nixlore.dev>
In-Reply-To: <314945@nixpkgs.nixlore.dev>
References: <314945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314945#issuecomment-2211707162
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > [db863ae](https://github.com/NixOS/nixpkgs/commit/db863ae6a444853ba42ef89f52197041002587d2) liburing: don't emit extra static libraries
> 
> I'm not opposed in principle, but this breaks `ceph` build (verified by testing build with that single change reverted). Example log: https://hydra.nixos.org/build/265092568/nixlog/2/tail

Hummm, that smells like something to be fixed in Ceph and not here. It looks like it's using/expecting either the static with the shared library stdenv's output or the inverse...
