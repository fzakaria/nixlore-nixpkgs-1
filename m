From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Thu, 04 Jul 2024 22:58:55 +0000
Message-ID: <272380.c2209626899@nixpkgs.nixlore.dev>
In-Reply-To: <272380@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#issuecomment-2209626899
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a couple more openjfx fixes:

- sed turns out to not be enough for openjfx fixup, changing back to perl
- fixed openjfx22 not picking up the config file (the derivation structure changed a little from 21 to 22 so I missed `ln -s $config gradle.properties` which was in `postPatch` in 21 but in `buildPhase` in 22)
- the ICU zips are now included in deps.json so their hashes don't have to be maintained separately

also, the update script had a race condition when multiple update scripts were running at the same time, that one's fixed as well
