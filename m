From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.langchain-core: 0.3.31 -> 0.3.35
Date: Sun, 16 Feb 2025 03:36:53 +0000
Message-ID: <382206.c2661220985@nixpkgs.nixlore.dev>
In-Reply-To: <382206@nixpkgs.nixlore.dev>
References: <382206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382206#issuecomment-2661220985
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm seeing a broken python-on-whales build happen during nixpkgs-review (#379906) and breaking a substantial number of downstream builds. You may need #382451.

So the issue here is that `dbx` overrides `pydantic` to `pydantic_1` which breaks python-on-whales but likely other packages as well. It might make more sense to try to jailbreak that first instead of patching python-on-whales to accept an old pydantic?
