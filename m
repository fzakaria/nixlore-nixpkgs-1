From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Sun, 02 Jun 2024 20:14:57 +0000
Message-ID: <307880.c2144007777@nixpkgs.nixlore.dev>
In-Reply-To: <307880@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#issuecomment-2144007777
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * LTO support. With this update, LTO works.

I can confirm. In #294504 I am relying on LTO to strip out unused store paths to avoid cyclic dependencies between outputs. This works fine on Linux, but did not on Darwin. After rebasing on this branch, I was able to use LTO to make it work. ~~LTO still gives slightly different results compared to LLVM's LTO on Linux or GNU's `--gc-sections`. I suspect the difference to be between the linker flags `--export-dynamic` on Linux and `-export_dynamic` on Darwin, which don't do exactly the same thing apparently.~~

Edit: I was just applying `-export_dynamic` to many more places than the postgres Makefile did for `--export-dynamic`. That explained the differences. LTO works fine / similar.
