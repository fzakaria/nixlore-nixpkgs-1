From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to deal with license compliance?
Date: Mon, 02 Feb 2026 21:00:18 +0000
Message-ID: <342570.c3837424852@nixpkgs.nixlore.dev>
In-Reply-To: <342570@nixpkgs.nixlore.dev>
References: <342570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342570#issuecomment-3837424852
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Quick download, then `appimage-run`, and indeed, duckstation just crashed at game start.

Works out of the box on my end...
Maybe because I have `programs.nix-ld.enable = true`?

The error message points to issues with Vulkan, so _maybe_ this solves it? (Throwing the idea randomly.)
```
export LD_LIBRARY_PATH=$(nix-build -E '(import <nixpkgs> {}).vulkan-loader' --no-out-link)/lib
```
Otherwise, maybe try the OpenGL rendering backend?
