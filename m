From: "Ten0" <Ten0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perf is potentially being miscompiled
Date: Sun, 28 Jan 2024 19:25:32 +0000
Message-ID: <282983.c1913697122@nixpkgs.nixlore.dev>
In-Reply-To: <282983@nixpkgs.nixlore.dev>
References: <282983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282983#issuecomment-1913697122
X-GitHub-Login: Ten0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My current workaround:
```nix
let pkgs12 = (import <nixpkgs> { config = { replaceStdenv = ({ pkgs }: pkgs.overrideCC pkgs.stdenv pkgs.gcc12); }; });
in pkgs12.linuxKernel.packages.linux_6_7.perf
```
takes a while to compile (recompiles perl and its dependencies), probably sub-optimal, but works.
