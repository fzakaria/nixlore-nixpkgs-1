From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.langchain-community: 0.3.22 -> 0.3.24
Date: Mon, 19 May 2025 19:24:49 +0000
Message-ID: <408199.c2892050783@nixpkgs.nixlore.dev>
In-Reply-To: <408199@nixpkgs.nixlore.dev>
References: <408199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408199#issuecomment-2892050783
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following up on bs4 vs. beautifulsoup4: the bs4 package is a stub, a trampoline that loads beautifulsoup4 and proxies the calls. I tested adding `bs4 = beautifulsoup4` in `python-aliases.nix` but then the runtime dependency check fails.

13 derivations patch out or substitute in place to swap `beautifulsoup4` for bs4. It looks like the only reasonable fix is to patch it upstream.
