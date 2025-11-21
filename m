From: "budimanjojo" <budimanjojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/man-db: set `preferLocalBuild = true`
Date: Fri, 21 Nov 2025 04:25:24 +0000
Message-ID: <366991.c3561342029@nixpkgs.nixlore.dev>
In-Reply-To: <366991@nixpkgs.nixlore.dev>
References: <366991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366991#issuecomment-3561342029
X-GitHub-Login: budimanjojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I fixed the problem by using action that install nix in multi-user daemon mode with `sandbox = true`. So, man-db doesn't build in single-user nix install, not sure if this is an issue before or after this commit and not sure if I should open a new GH issue for this. Just FYI.

Edit:
It fails with or without `preferLocalBuild = true`, so the problem is not related to this commit at all but the `man-cache` package simply doesn't build on single-user nix installation.
