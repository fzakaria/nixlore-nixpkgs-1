From: "JJJollyjim" <JJJollyjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perf is potentially being miscompiled
Date: Thu, 01 Feb 2024 09:58:45 +0000
Message-ID: <282983.c1920944396@nixpkgs.nixlore.dev>
In-Reply-To: <282983@nixpkgs.nixlore.dev>
References: <282983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282983#issuecomment-1920944396
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a workaround which only rebuilds 3 packages:
```nix
(linuxKernel.packagesFor (linuxKernel.kernels.linux_6_7.override {stdenv = gcc12Stdenv; buildPackages = pkgs.buildPackages // { stdenv = gcc12Stdenv;};})).perf
```
