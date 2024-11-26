From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: 0.5.2 -> 0.5.4
Date: Tue, 26 Nov 2024 18:07:23 +0000
Message-ID: <357716.c2501616524@nixpkgs.nixlore.dev>
In-Reply-To: <357716@nixpkgs.nixlore.dev>
References: <357716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357716#issuecomment-2501616524
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh, because all other updates went to staging too. Since the dependencies are only cheap python deps we push future updates to master.

AIUI all NixOS tests depend on `uv` via `ruff`; ofborg doesn’t report those, but they add a substantial number of rebuilds to the total, and I believe they’re somewhat expensive jobs. I recommend keeping it to `staging`; we’ve already had some painful `master` bumps just from PRs that don’t go over the 1000‐package threshold (especially since the bottleneck is not so much related to the cost of the actual builds).
