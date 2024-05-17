From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] typst: add `updateScript`, run tests
Date: Fri, 17 May 2024 18:03:59 +0000
Message-ID: <312484.c2118134740@nixpkgs.nixlore.dev>
In-Reply-To: <312484@nixpkgs.nixlore.dev>
References: <312484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312484#issuecomment-2118134740
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream integration tests capture the CLI args, and defines [`--num-threads`](pkgs/build-support/rust/hooks/cargo-check-hook.sh). So I added a `postPatch` step to replace it with `--test-threads`, as passed by [`cargo-check-hook.sh`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/rust/hooks/cargo-check-hook.sh#L39)
