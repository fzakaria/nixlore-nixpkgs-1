From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron_32: fix log spam when building on aarch64-linux
Date: Mon, 03 Feb 2025 12:46:38 +0000
Message-ID: <378988.c2630851769@nixpkgs.nixlore.dev>
In-Reply-To: <378988@nixpkgs.nixlore.dev>
References: <378988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378988#issuecomment-2630851769
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds on `aarch64-linux` and the log file is around 13 MiB (uncompressed) at the end.

We still get
```
Warning: supplying the --target argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
```
roughtly ~35k times since #323869, but I haven't had time to fix that yet.
But at least with 13 MiB < 64 MB (sic!), the build should no longer get killed on h.n.o 🫠
