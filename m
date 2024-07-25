From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Sage: Fix on Darwin
Date: Thu, 25 Jul 2024 09:09:11 +0000
Message-ID: <264126.c2249847915@nixpkgs.nixlore.dev>
In-Reply-To: <264126@nixpkgs.nixlore.dev>
References: <264126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264126#issuecomment-2249847915
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will leave a more detailed review in the next few days, but so far I just wanted to thank you for the thought and effort put into supporting Darwin properly!

Two minor things: If possible, I'd like the gfan patch and the disabling of Singular doctests to apply only on Darwin, because they have (very minor) downsides. Also, I'd consider removing the `/tmp` cleanup from Singular's installPhase once you're done testing your changes, since I think Hydra uses a sandbox on all platforms.

Edit: Sorry, I missed that the Singular doctest patch is applied only for Clang builds. I think that's fine.
