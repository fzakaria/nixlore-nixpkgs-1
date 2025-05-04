From: "pcc" <pcc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: stop passing --with-ld when cross compiling
Date: Sun, 04 May 2025 21:09:06 +0000
Message-ID: <400734.c2849418236@nixpkgs.nixlore.dev>
In-Reply-To: <400734@nixpkgs.nixlore.dev>
References: <400734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400734#issuecomment-2849418236
X-GitHub-Login: pcc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> rather than changing the whole approach to use `$PATH` instead of `-B`, we can restore the suffix-less `-B` option and that should work around the bug.

Do you mean that we would also pass `-B` without the target prefix like the argument that was being passed before #395000? That was basically the approach that I tried in an earlier version of this change (https://github.com/NixOS/nixpkgs/commit/e1cdb2c123db9c4a6d6b68dcec127fce73d85eed, note that this was on the master branch so I didn't have your change). Unfortunately, when I tried that, it didn't work for cross-compiling because gcc doesn't add the target prefix when searching for the linker in `-B` paths.
