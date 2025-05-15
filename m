From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] celestegame: init at 1.4.0.0{,+everest.5806}
Date: Thu, 15 May 2025 04:38:31 +0000
Message-ID: <371078.c2882236530@nixpkgs.nixlore.dev>
In-Reply-To: <371078@nixpkgs.nixlore.dev>
References: <371078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371078#issuecomment-2882236530
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, some notes from building the nixos module and integrating with olympus:

- gameDir seems to be not actually useful seeing as its stated purpose is for olympus, since olympus can't actually launch out of this dir because it needs the wrapper. This could be mitigated if we rewrote the wrapper to take as argv[1] the executable to launch, but idk I think I would rather link the current game derivation as part of activation (i.e. into /etc). Not sure how you want to handle this for the non-nixos case.
- In order to get olympus to launch and install mods for the wrapped celeste, the celeste wrapper needs to replicate a little bit of the Celeste directory structure, so far just symlinking Mods and Celeste.{exe,dll}
- the everest that was pinned is missing a commit that makes vanilla work
- I had to patch olympus to be able to communicate to it where the celeste installation was. see https://github.com/EverestAPI/Olympus/pull/122

today's work can be found in https://github.com/NixOS/nixpkgs/commit/8c424cd65e565510b56f446936ad71eb64042bfa with the olympus stuff mostly isolated to https://github.com/NixOS/nixpkgs/commit/6aed0f066ef4105d4e4fea2425fc3d6c3cf8aaa7. Feel free to grab the diffs for the celeste wrapper.
