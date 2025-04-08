From: "jimeh" <jimeh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: fails to launch on macOS Sequoia 15.4
Date: Tue, 08 Apr 2025 22:23:33 +0000
Message-ID: <395169.c2787787205@nixpkgs.nixlore.dev>
In-Reply-To: <395169@nixpkgs.nixlore.dev>
References: <395169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395169#issuecomment-2787787205
X-GitHub-Login: jimeh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@purcell In case it helps, I was getting duplicate rpaths in binaries built by libgccjit thanks to having duplicate entries in the `LIBRARY_PATH` environment variable.

And possibly a dumb question/suggestion, but could a generic rpath de-duplication tool/script/something be created that simply runs against any macOS macho binary files as a final step when building a nix package?

Doing a general google for "macOS 15.4 duplicate LC_RPATH" yields a number of results related to various projects. So this isn't really something specific to nix, but maybe nix is uniquely positioned to at least resolve the issue for all packages in nixpkgs? I am saying this knowing very little of how nix/nixpkgs build system works though ^_^
