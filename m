From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: 2023-final -> 2024.20241027
Date: Sat, 02 Nov 2024 19:05:34 +0000
Message-ID: <351790.r2411506381@nixpkgs.nixlore.dev>
In-Reply-To: <351790@nixpkgs.nixlore.dev>
References: <351790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351790#pullrequestreview-2411506381
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks great. The osda package change is a bit worrying – I think we must either trust TeX Live and Debian and include it, or remove it altogether. I made other minor suggestions.

In the meanwhile, I am trying to run nixpkgs-review on Intel Darwin but it will take a while (and the Cambridge CTAN mirror keeps timing out... not a good time for rebuilding TeX Live in the UK!).

An additional discovery: texliveInfraOnly now depends on LuaTeX, because rungs is a Lua script. That kind of ruins the core/core-big distinction. Something to keep in mind for the next refactor.

PS: I am surprised OfBorg shows such a small rebuild. Good for us anyway, we can merge directly to master.

PPS: the first commit message says '2023' instead of '2024'!
