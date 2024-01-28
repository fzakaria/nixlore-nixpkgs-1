From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.apple_sdk.frameworks.CoreFoundation: drop hook
Date: Sun, 28 Jan 2024 23:00:34 +0000
Message-ID: <284629.c1913750514@nixpkgs.nixlore.dev>
In-Reply-To: <284629@nixpkgs.nixlore.dev>
References: <284629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284629#issuecomment-1913750514
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am targeting this for backporting to fix the cross-compilation issue in 23.11. Since the hook is already not present by default, this change will only affect packages that explicitly use the CoreFoundation framework as a build input.

Sounds like a bit of a risky change to backport to `23.11`. Is `bacula` the only darwin package that required patching, or was that the only one tested? Keep in mind that this could also affect custom derivations outside of nixpkgs.

Wouldn't it be safer to backport #284288 and only apply this MR to `unstable`?
