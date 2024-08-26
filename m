From: "PierreBeucher" <PierreBeucher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: novops gets built twice
Date: Mon, 26 Aug 2024 15:20:01 +0000
Message-ID: <337466.c2310470943@nixpkgs.nixlore.dev>
In-Reply-To: <337466@nixpkgs.nixlore.dev>
References: <337466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337466#issuecomment-2310470943
X-GitHub-Login: PierreBeucher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most tests are integration test relying on container image pull and/or infra as code setup (requiring Cloud account) against which Novops is tested, so not really suitable to be run as part of Nix packaging.

Cargo distinguish optimized build and "quick" build for development, I guess the test build is not optimized whereas the Nix package build is using the optimized build - not sure though, just a wild guess. You can take a look here: https://doc.rust-lang.org/book/ch14-01-release-profiles.html
