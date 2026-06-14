From: "srd424" <srd424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `tmp.nix`: mount `/tmp` on a `tmpfs`
Date: Sun, 14 Jun 2026 21:38:59 +0000
Message-ID: <338181.c4703160406@nixpkgs.nixlore.dev>
In-Reply-To: <338181@nixpkgs.nixlore.dev>
References: <338181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338181#issuecomment-4703160406
X-GitHub-Login: srd424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nix has changed its build dir to outside `/tmp` in commit [`88b7db1`](https://github.com/NixOS/nix/commit/88b7db1ba455926868dd61f5ea39e454e5fb0433). Can this PR be reviewed again?

There are other uses of TMPDIR which can still be problematic though - for example, I'm running in a container with a 256MB tmpfs on `/tmp`, which is not enough for nix-prefetch-url to download nixpkgs (currently 326MB.) Historically `/tmp` has often been for "trivially" sized files; bulk temporary data should be in `/var/tmp`.
