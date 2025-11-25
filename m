From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grafana: cross-compilation x86-64 -> aarch64 fails
Date: Tue, 25 Nov 2025 23:59:06 +0000
Message-ID: <412386.c3578114986@nixpkgs.nixlore.dev>
In-Reply-To: <412386@nixpkgs.nixlore.dev>
References: <412386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412386#issuecomment-3578114986
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Progress https://github.com/NixOS/nixpkgs/pull/465092



> `passthru` is fine, but the scope in `pkgs/by-name/ya/yarn-berry/fetcher/default.nix` is not spliced correctly

makeScopeWithSplicing' is splicing inside the scope(s callPackage), we need the scope top-level so they can be spliced for the outside users too.
