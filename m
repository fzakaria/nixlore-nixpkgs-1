From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib.types.attrNamesToTrue: add
Date: Sun, 15 Jun 2025 18:52:05 +0000
Message-ID: <407575.c2974577579@nixpkgs.nixlore.dev>
In-Reply-To: <407575@nixpkgs.nixlore.dev>
References: <407575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407575#issuecomment-2974577579
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the use of `attrNamesToTrue` should be sufficiently covered by https://github.com/NixOS/nixpkgs/pull/413162

I also think these types make sense, but as *helpers for migration* or if somebody likes the *convienience of polymorphism* but that is not really requested by anyone yet. 

However the original PR used this type together with `apply = v: lib.attrNames (lib.filterAttrs (_: v: v) mods);` which turned the value back into a list of string. So i don't see that we need it right now for any kind of migration purpose.
Deduplication can be done with #413162 (Which is more of the *'correct'* type in my opinion)
