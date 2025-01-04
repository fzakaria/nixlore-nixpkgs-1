From: "fleaz" <fleaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/frigate: Also listen on port 5000
Date: Sat, 04 Jan 2025 13:02:51 +0000
Message-ID: <370762.c2571282128@nixpkgs.nixlore.dev>
In-Reply-To: <370762@nixpkgs.nixlore.dev>
References: <370762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370762#issuecomment-2571282128
X-GitHub-Login: fleaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is strange...

Yes I'm using frigate with the default authentication enabled and depending on if I use port 80 or 5000 to connect, this works for me with and without authentication.

The machanism isn't even that complicated so I'm not sure where this breaks for you. The /auth location with write the server port you connected to into the `x-server-port` header [here](https://github.com/fleaz/nixpkgs/blob/3c30d8182ee17525bf66e815b1fa56d58170a17d/nixos/modules/services/video/frigate.nix#L249) and then the Auth function in frigate will heck this header value and automatically accept your request as authenticated if the value is 5000 [here](https://github.com/blakeblackshear/frigate/blob/e7ad38d8274ceb99b4f4412c1c4d6a858065d895/frigate/api/auth.py#L197).

The really weird part is that you get a `403 Forbidden` and not a `401 Authorization Required`, which I'm not even sure is coming from frigate...

I extended the test for our module and added a unauthenticated call to localhost:5000 and the test is also working fine.

Can you please curl `/api/version` on your normal frigate nginx vhost as a test? This should definitively give you a 401 and not a 403.
