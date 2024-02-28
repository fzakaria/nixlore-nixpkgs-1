From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Yuzu: create multiplayer service module
Date: Wed, 28 Feb 2024 17:25:10 +0000
Message-ID: <280731.c1969484524@nixpkgs.nixlore.dev>
In-Reply-To: <280731@nixpkgs.nixlore.dev>
References: <280731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280731#issuecomment-1969484524
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nyabinary It's in a ready to use state, but there are always a few more things that could be polished.
I was waiting for some feedback before investing more time.

@K900 No there isn't. I tried multiple designs and I found this one to be the simplest and most robust. It's a little bit verbose and uses bash arrays, but it means whitespace characters can safely be passed around.

The big thing that dictated this unconventional design is that I wanted to be able to store my password in a secret and that `yuzu-room` cannot read its password from a file.
I think many other services in nixpkgs do similar things when confronted with those constraints. On the top of my head, `hostapd` does even weirder things to generate its config file at runtime to be able to feed it secret passwords.

Anyway, I'm open to any suggestions.
