From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/top-level: make package sets composable (reapply)
Date: Sun, 02 Feb 2025 20:56:38 +0000
Message-ID: <376988.c2629551889@nixpkgs.nixlore.dev>
In-Reply-To: <376988@nixpkgs.nixlore.dev>
References: <376988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376988#issuecomment-2629551889
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This broke the `userborn-*` tests. They set `nixpkgs.hostPlatform = config.nixpkgs.hostPlatform` which doesn't work anymore. Setting it to `pkgs.stdenv.hostPlatform` also doesn't work, however.

Ah. I only grepped for `hostPlatform = ...` patterns to fix, but this uses `inherit (config.nixpkgs) hostPlatform`. Will look at it.
