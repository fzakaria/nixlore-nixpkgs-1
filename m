From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mongodb-ce-8.0.4: Did not find version 8.0.4 in the output of the command
Date: Sun, 26 Jan 2025 22:10:24 +0000
Message-ID: <377016.c2614610914@nixpkgs.nixlore.dev>
In-Reply-To: <377016@nixpkgs.nixlore.dev>
References: <377016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377016#issuecomment-2614610914
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this can't be fixed, so it's probably best to move the version check out of the `installCheckPhase` and back into `passthru.tests`. The problem is that mongod uses tcmalloc, which requires access to `/sys/devices/system/cpu/possible`, something that is denied in the Nix build sandbox. This cannot be bypassed according to <https://www.mongodb.com/community/forums/t/disable-numpossiblecpusnocache-check/301832/2> and <https://github.com/google/tcmalloc/issues/245>.

I'll open another PR in a moment.

Edit: of course, the passthru test also wouldn't work on Linux, so I will instead leave in the install check and only enable it on darwin.
