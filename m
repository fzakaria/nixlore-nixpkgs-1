From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: notion
Date: Wed, 23 Apr 2025 14:38:16 +0000
Message-ID: <395159.c2824539330@nixpkgs.nixlore.dev>
In-Reply-To: <395159@nixpkgs.nixlore.dev>
References: <395159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395159#issuecomment-2824539330
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/401134

Could you see if this solves the error? My understanding is the functions `strdup` and `fdopen`
were used without including the necessary header files (`<string.h>` and `<stdio.h>`, respectively). Nixpkgs compiles with strict C99 standards (`-std=c99` `-pedantic`), which requires defining `_POSIX_C_SOURCE` before including standard headers to make POSIX functions like `strdup` and `fdopen` available.

Since I'm running wayland, I can't run notion as a nested session but the compilation issue is fixed. Though maybe upstream can help us by conforming to stricter C99 standards.
