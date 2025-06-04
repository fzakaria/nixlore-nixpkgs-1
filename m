From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprgraphics: revert switch to spng
Date: Wed, 04 Jun 2025 15:19:28 +0000
Message-ID: <413682.c2940438923@nixpkgs.nixlore.dev>
In-Reply-To: <413682@nixpkgs.nixlore.dev>
References: <413682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413682#issuecomment-2940438923
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright will do :+1:

If we won't be stuck for all eternity on a bitrotten `spng` i am happy.

There are a total of three packages still depending on `spng` in nixpkgs, `hyprgraphics` is one of them. The goal is to get rid of these wonky unmaintained libs, not make them more load-bearing. I was a bit disappointed to see the commit adding the extra dep just in January this year, but if it can be fixed then patching `spng` tests (https://github.com/NixOS/nixpkgs/pull/413837) is the better interim solution.

Conjecture:
`spng` seems to have broken because of PNGv3 support in `libpng` - it stands to reason `spng` therefore (now) violates the specification, also impacting compatibility and highlighting its lack of maintenance. Without having reproduced this, color space on PNGv3 pngs is therefore probably wrong in hyprgraphics.
