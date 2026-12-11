From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.google-cloud-firestore: 2.34.1 -> 2.34.2
Date: Fri, 11 Dec 2026 18:26:21 +0000
Message-ID: <599572.c7630562172@nixpkgs.nixlore.dev>
In-Reply-To: <599572@nixpkgs.nixlore.dev>
References: <599572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599572#issuecomment-7630562172
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, the Hydra runs are good but the bot reports that its attempts at building them with this PR failed. Which indicates this PR possibly regressed them.

There was a transient build failure. `pytest` was creating a working directory and not cleaning it up at the end, so when user `nixbld1` ran a test and left the directory behind, `nixbld2` would try to reuse the directory and fail.

The only failure that repeated was `python3Packages.mmengine`, see #600944
