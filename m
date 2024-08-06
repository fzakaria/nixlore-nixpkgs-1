From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veloren: init at 0.16.0
Date: Tue, 06 Aug 2024 15:45:14 +0000
Message-ID: <267239.c2271605180@nixpkgs.nixlore.dev>
In-Reply-To: <267239@nixpkgs.nixlore.dev>
References: <267239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267239#issuecomment-2271605180
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had managed to:
1. remove the assets from the source
2. fetching them with another FOD with `lib.dontDistribute`
3. using `buildEnv` to join the game and the assets without creating a runtime dependency
4. patching the game to find the assets directory by going up relative to argv[0]

but then I found out it needs access to the assets while compiling some subpackage. grrr...
This makes the main derivation depend on the assets at build time, so hydra still needs to fetch them making all of the above pointless.

So, fine, I give up on not wasting disk space.
