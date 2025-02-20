From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.aiohttp: 3.11.11 -> 3.11.12
Date: Thu, 20 Feb 2025 19:06:21 +0000
Message-ID: <383463.c2672426173@nixpkgs.nixlore.dev>
In-Reply-To: <383463@nixpkgs.nixlore.dev>
References: <383463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383463#issuecomment-2672426173
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't go with the python-on-whales justification. The rebuild count triggered by that is way to big to be useful.

When I tested in nixpkgs-review, the build count was around 700, but the fanout seems to be much larger.

This particular change is linked to the problem where building aiohttp for a project builds python-on-whales (which builds dbx, based on Pydantic_1), then the python-on-whales build fails and thus the aiohttp build fails.Unfortunately, fixing dbx seems to be intractable.

But attempting that same rebuild now works (aiohttp, python-on-whales) so it may have been a transient issue. I'll drop that one commit and edit the description.
