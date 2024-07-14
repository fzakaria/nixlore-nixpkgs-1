From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nix-channel: do not set empty nix-path when disabling channels
Date: Sun, 14 Jul 2024 18:01:18 +0000
Message-ID: <323613.c2227429816@nixpkgs.nixlore.dev>
In-Reply-To: <323613@nixpkgs.nixlore.dev>
References: <323613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323613#issuecomment-2227429816
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do I understand correctly that `NIX_PATH` is set to `""` by the configuration

Yes.

> and it would take for example `unset NIX_PATH` in a `shellHook` to cause these warnings to be printed?

The warnings are printed regardless of whether `NIX_PATH` is set. They're printed by the NixOS activation script.

The circumstance that I ran into where Nix was using an unintended default was running things with `env -i`, but I imagine the situation you described applies as well.

> That seems beneficial, because the intent of `unset NIX_PATH` is probably to ignore external `NIX_PATH` configuration such as system channels, and probably not "I don't care; use the system stuff", which is quite the opposite of what they probably want!

Agreed! In my case, I expected the script to fail with `'nixpkgs' was not found in the Nix search path`, instead of using the channels from when I installed NixOS :)
