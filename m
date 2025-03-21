From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo: 10.0.1 -> 10.0.2
Date: Fri, 21 Mar 2025 15:20:57 +0000
Message-ID: <391862.c2743703010@nixpkgs.nixlore.dev>
In-Reply-To: <391862@nixpkgs.nixlore.dev>
References: <391862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391862#issuecomment-2743703010
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ssh is segfaulting in forgejo.passthru.tests.mysql ( 😬 )

Lower the build concurrency on your machine.
`nix-build --max-jobs 1` or in case of your `nixpkgs-review` command, use `nixpkgs-review pr 391862 --build-args '--max-jobs 1' --package forgejo --package forgejo.passthru.tests`.
