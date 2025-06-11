From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] versionCheckHook: Default `versionCheckProgram` to `mainProgram`
Date: Wed, 11 Jun 2025 15:59:32 +0000
Message-ID: <412768.c2963375263@nixpkgs.nixlore.dev>
In-Reply-To: <412768@nixpkgs.nixlore.dev>
References: <412768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412768#issuecomment-2963375263
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ambroisie the main issue I have with `testers.testVersion` is that its intended usage is in `passthru`, which means packages can successfully rebuild despite the version number being wrong. `nixpkgs-review` will report successful runs, while hydra (which runs `passthru.tests`) will report failure. 
I plan on doing a treewide to update packages appropriately as well, once this PR is merged. :)
