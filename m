From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tandoor-recipes: fix database leak when serving media
Date: Sun, 09 Mar 2025 15:45:19 +0000
Message-ID: <386167.c2708924042@nixpkgs.nixlore.dev>
In-Reply-To: <386167@nixpkgs.nixlore.dev>
References: <386167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386167#issuecomment-2708924042
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The module now contains a warning and uses `system.stateVersion` to check if it should change `MEDIA_ROOT` or not. The `MEDIA_ROOT` `StateDirectory` is now only created if it's left at default. So if someone has different preferences it will not create the `StateDirectory` for `MEDIA_ROOT`.

Both the newest NixOS and NixOS 24.11 are now tested.

I forgot to ping the actual maintainer of this module when I opened the PR, sorry for that @jvanbruegge. I'd appreciate your input!
