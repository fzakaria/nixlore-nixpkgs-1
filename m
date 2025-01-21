From: "keegancsmith" <keegancsmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xcrun breaks interactive applications
Date: Tue, 21 Jan 2025 15:30:02 +0000
Message-ID: <358795.c2605049862@nixpkgs.nixlore.dev>
In-Reply-To: <358795@nixpkgs.nixlore.dev>
References: <358795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358795#issuecomment-2605049862
X-GitHub-Login: keegancsmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drive-by comment for helping others who may have run into this with bazel inside of nix on darwin. Bazel does detection of which command line flags are supported by a compiler via running a noop compilation with the flag and seeing if it complains on stderr [1].

Before this was fixed this lead to errors like bazel trying to use the flag `-fno-canonical-system-headers` with clang. Thanks for fixing!

[1]: https://sourcegraph.com/github.com/bazelbuild/rules_cc@6be85c266b1df3a5bd38290c814d83ee643185dd/-/blob/cc/private/toolchain/unix_cc_configure.bzl?L144-154
