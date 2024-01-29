From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.apple_sdk.frameworks.CoreFoundation: drop hook
Date: Mon, 29 Jan 2024 00:32:02 +0000
Message-ID: <284629.c1913782027@nixpkgs.nixlore.dev>
In-Reply-To: <284629@nixpkgs.nixlore.dev>
References: <284629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284629#issuecomment-1913782027
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sounds like a bit of a risky change to backport to `23.11`. Is `bacula` the only darwin package that required patching, or was that the only one tested? Keep in mind that this could also affect custom derivations outside of nixpkgs.

bacula was tested because it was called out in the comments as needing the hook. The actual problem was that its `configure` script was failing to find and add CoreFoundation to its configure flags.

> Wouldn't it be safer to backport #284288 and only apply this MR to `unstable`?

It would be less risky. If you want to retarget your PR to staging-23.11, I can drop the backport label from this one.
