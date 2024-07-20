From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages: migrate code generation to use JSON
Date: Sat, 20 Jul 2024 18:16:00 +0000
Message-ID: <328272.c2241250036@nixpkgs.nixlore.dev>
In-Reply-To: <328272@nixpkgs.nixlore.dev>
References: <328272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328272#issuecomment-2241250036
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed a commit that redoes the code-gen logic from scratch in python, since I was struggling with the R code.

The only difference I found in the result was how it ordered the items in the `depends` list.
This happened because, according to Python, numeric characters are earlier than `_` in the lexicographical ordering, but in R, it's the other way around.
