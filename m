From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildLuarocksPackage: save luarocks config as derivation
Date: Sun, 26 Nov 2023 02:06:40 +0000
Message-ID: <269402.c1826467728@nixpkgs.nixlore.dev>
In-Reply-To: <269402@nixpkgs.nixlore.dev>
References: <269402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269402#issuecomment-1826467728
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

apologies if this caused issues. 
How does this cause 100K evals ?  maintainers/scripts/luarocks-packages.csv is 118 lines so we have ~ N ~ 100 lua packages per lua interpreter, of which we have ~10 . so 10N. 
This PR adds one derivation per lua package so it doubles the number of derivations so I would think this adds 1000 derivations (per platform) ? even if I missed sthg 100K seems like a lot ? or do I misunderstand how this works ?
