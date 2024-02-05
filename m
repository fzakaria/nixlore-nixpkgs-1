From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README.md: clarify guidelines for `meta.mainProgram`
Date: Mon, 05 Feb 2024 15:39:21 +0000
Message-ID: <281490.c1927281789@nixpkgs.nixlore.dev>
In-Reply-To: <281490@nixpkgs.nixlore.dev>
References: <281490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281490#issuecomment-1927281789
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The suggestions make sense, but for some reason the exact phrasing felt a bit off, and I was trying to think of a phrasing that better expresses the intent. I'll update the PR this week once I figure that out.

Also, as per a PR linked above, there is a case where `meta.mainProgram` is not hardcoded, but in that scenario I find it acceptable, because a dedicated variable was created to set the name of the binary (`$out/bin/${exec}`, so it seems acceptable to use `meta.mainProgram = exec;` in this case).

Do we agree on that and if so, is there a good phrasing to account for that while still discouraging using `pname`? Or should we entirely go with hardcoded strings, and even update that package as well?
