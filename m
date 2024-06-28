From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] trivial: make pkgs.writeText always fixed output
Date: Fri, 28 Jun 2024 12:02:31 +0000
Message-ID: <318872.c2196754235@nixpkgs.nixlore.dev>
In-Reply-To: <318872@nixpkgs.nixlore.dev>
References: <318872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318872#issuecomment-2196754235
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would have been caught if ofborg had a way to find its use in `pkgs/build-support/trivial-builders/test/sample.nix`. That's not for a test that's dedicated for `writeFile` but rather some other "trivial" builders (I hate that term) that happen to use it to generate test data. So that might not be feasible, because it can't possibly run everything remotely related to any change, so it'd be best to have some dedicated tests for `writeFile` and make ofborg find those based on commit messages or changed file paths.
