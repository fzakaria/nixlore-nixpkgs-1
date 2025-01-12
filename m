From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: postgresql on darwin with tests enabled
Date: Sun, 12 Jan 2025 16:04:08 +0000
Message-ID: <371242.c2585791347@nixpkgs.nixlore.dev>
In-Reply-To: <371242@nixpkgs.nixlore.dev>
References: <371242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371242#issuecomment-2585791347
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC Hydra had one single native `x86_64-darwin` builder until fairly recently. I think that went away earlier than November 25 though.

The builders have had some other changes though (macOS upgrades, using the Nix daemons to run builds, etc.), and Darwin has had a number of changes recently (the SDK rework – though that landed prior to November – but also the LLVM upgrade and so on). I’m not sure what it could be in this case. I’m also not sure who to ping for such an arcane failure; we have people who know Darwin and people who know Postgres, but I’m not sure if we have people who know both :)

I don’t think it would be the end of the world to just mark it as broken, but I do imagine Postgres on Darwin gets some use for development environments. Have you tried reproducing the failure on the community builder? `git bisect start --first-parent` is usually a good first step for these kinds of situations.
