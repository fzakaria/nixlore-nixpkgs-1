From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "build(deps): bump cachix/install-nix-action from 30 to 31"
Date: Tue, 18 Mar 2025 21:50:31 +0000
Message-ID: <390695.c2734821726@nixpkgs.nixlore.dev>
In-Reply-To: <390695@nixpkgs.nixlore.dev>
References: <390695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390695#issuecomment-2734821726
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not even sure if this is because of nix 2.26. These store path references errors can occur by chance as I learned with https://github.com/Mic92/nixos-aarch64-images/

Hm. I checked the GHA logs. For a random occurrence, it was way too systematic. After the bump was merged, at least 10 eval / compare jobs failed with this error (I stopped counting afterwards). At the same time - no other jobs for eval / compare succeeded (technically 3 succeeded "after" the merge, but they were still running against an older commit on the target branch).

Did the update for cachix/install-nix-action do anything else except bumping nix?

I will try to just bump the action in my fork tomorrow and see whether it replicates in CI.
