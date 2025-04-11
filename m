From: "jimeh" <jimeh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: fails to launch on macOS Sequoia 15.4
Date: Fri, 11 Apr 2025 19:47:25 +0000
Message-ID: <395169.c2797887960@nixpkgs.nixlore.dev>
In-Reply-To: <395169@nixpkgs.nixlore.dev>
References: <395169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395169#issuecomment-2797887960
X-GitHub-Login: jimeh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gcv yeah, compiled output from libgccjit seems to copy all rpaths from the shared library, duplicates and all, and also any paths in the `LIBRARY_PATH` env var.

So really the proper fix here is to rebuild both the libgccjit and emacs packages after a duplicate rpath cleanup process of some kind has been put in place.

Ideally, any Mach-O binary files in any nix package should undergo the same cleanup operation as part of building packages.
