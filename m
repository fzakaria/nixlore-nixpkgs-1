From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rustPlatform.fetchCargoTarball: support pname+version
Date: Sat, 10 Aug 2024 01:47:03 +0000
Message-ID: <332975.c2278932105@nixpkgs.nixlore.dev>
In-Reply-To: <332975@nixpkgs.nixlore.dev>
References: <332975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332975#issuecomment-2278932105
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Funnily enough, it seem like there's several packages that already _assumed_ that `fetchCargoTarball` could accept `pname`+`version`, resulting in hash mismatches after this PR. Therefore, to preserve this as a zero-rebuild PR, I'd have to not-pass those attrs in those cases.

Someone actually almost noticed this in `python312Packages.datafusion` but didn't seem to understand why.
