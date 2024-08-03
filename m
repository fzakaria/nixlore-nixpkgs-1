From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Set literal NIX_PATH in 'other distro' docs
Date: Sat, 03 Aug 2024 16:13:41 +0000
Message-ID: <331433.c2266918822@nixpkgs.nixlore.dev>
In-Reply-To: <331433@nixpkgs.nixlore.dev>
References: <331433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331433#issuecomment-2266918822
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, weird. While Nix documentation is certainly still not complete on all that stuff, what works for sure is `-I nixpkgs=channel:nixpkgs-unstable`. Parsing those formats should the same code path for `NIX_PATH`, but maybe I missed something.

If you have the time, I recommend taking a stroll through the Nix codebase. A meaningful entry point is the `initStore()` procedure, and the `NIX_PATH` stuff happens in the `EvalState`, `EvalSettings` and `Args` classes.
