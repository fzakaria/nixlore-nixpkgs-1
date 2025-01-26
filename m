From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pkgs/top-level: make package sets composable
Date: Sun, 26 Jan 2025 14:36:25 +0000
Message-ID: <303849.c2614450706@nixpkgs.nixlore.dev>
In-Reply-To: <303849@nixpkgs.nixlore.dev>
References: <303849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303849#issuecomment-2614450706
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This broke container tests, and probably everything else that uses stub-ld: https://hydra.nixos.org/build/286424899

Thanks for handling the revert. `stub-ld` depends on `pkgs.pkgsStatic` in nixos modules - which was still broken. What I tried here to fix the nixos/nixpkgs module wasn't enough.

Trying again with a better fix for the nixos side in #376988.
