From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddnet: use mold over ld.gold
Date: Fri, 11 Dec 2026 17:02:26 +0000
Message-ID: <600261.c7628088786@nixpkgs.nixlore.dev>
In-Reply-To: <600261@nixpkgs.nixlore.dev>
References: <600261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600261#issuecomment-7628088786
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211170226.KjPA6DHfWGTlv-bxjE8FpfVHAbHH29fSrwhpljm2JyQ@z>

> I think this is more about ensuring mold gets picked if it is available.

I don't think so, cmake has `-DCMAKE_LINKER_TYPE=MOLD` to support this if you just wanted to *allow* building with it. Because it's auto-detected I think upstream is instead stating a preference.

> While gold is deprecated I assume we are going to solve this centrally in stdenv

Yep, I have a "drop gold" draft PR https://github.com/NixOS/nixpkgs/pull/597660 which will eventually resolve this but I want to make sure there are 0 in-tree users first.
