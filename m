From: "DaRacci" <DaRacci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alvr: build from source
Date: Mon, 28 Oct 2024 11:09:35 +0000
Message-ID: <308097.c2441283659@nixpkgs.nixlore.dev>
In-Reply-To: <308097@nixpkgs.nixlore.dev>
References: <308097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308097#issuecomment-2441283659
X-GitHub-Login: DaRacci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @LuNeder ALVR is working for me, using my [nix-config](https://github.com/DaRacci/nix-config) built on 2024-10-24
> 
> Can you provide a revision of nixpkgs? Also, when you say ALVR is working, do you mean ALVR + SteamVR -> you can actually use it, show you library, fire up a game, etc.?

NixPkgs rev was 4c2fcb090b1f3e5b47eaa7bd33913b574a11e0a0, This was working fully inside a game on steam; I've just updated my system and can confirm the same, ALVR + steam no longer works.

Only way to do this will be a bisect i think, since that puts the change between the 18th and 20th which should be a small enough sample to do without too much pain.

Visual Diff: 
![image](https://github.com/user-attachments/assets/9ad0b1ee-89a2-40d5-8728-df1ede29f471)

~~So i see a few things that it could be just by eye, NVIDIA driver update from 560 to 565 and Kernel from 6.11.4 to 6.11.5; I don't have any more time to debug this, but hopefully this helps someone.~~

Just checked against LuNeders diff, they didn't update kernel above 6.11.4 or NVIDIA past 560.
