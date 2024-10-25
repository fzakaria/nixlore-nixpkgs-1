From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clang: skip the `-nostdlibinc` patch on Darwin; ld64: search standard library locations
Date: Fri, 25 Oct 2024 00:02:18 +0000
Message-ID: <349555.c2436541273@nixpkgs.nixlore.dev>
In-Reply-To: <349555@nixpkgs.nixlore.dev>
References: <349555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349555#issuecomment-2436541273
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Summary of the state of things: it bootstraps fine and fixes the regression, can build Swift, Zed, etc., but the .NET build fails due to Swift‐related `ld64` wrapper flag issues that need to be diagnosed; it’s possible that part of the flags wrapper just needs to be restored, at least for now, though it could also theoretically be worked around in the .NET rebuild. I will investigate tomorrow; I hope it is okay for this to miss the deadline by a day since the circumstances in which this is at all a breaking change are very marginal and it will be many days before the `staging` cycle this lands in even starts anyway.
