From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord with Vencord not working/ app is damaged
Date: Thu, 14 Nov 2024 18:42:59 +0000
Message-ID: <355950.c2477161064@nixpkgs.nixlore.dev>
In-Reply-To: <355950@nixpkgs.nixlore.dev>
References: <355950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355950#issuecomment-2477161064
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you that worked, it opens now, but since it updated on launch there is no vencord.

When you open Discord did it ask you to enter your password *(AFTER the prompt in system settings)* in order to update Discord?

If that's the case, then you will have to log out of macOS, log in, then `sudo nix store delete /nix/store/....-Discord` and rebuild your system to download Discord again

To avoid all of this mess in the future, make sure to run Discord first from the terminal *(by just running `discord`)* so it runs the Python script (https://github.com/NixOS/nixpkgs/blob/7421ff3aa29d1a7da7bf0302b9e640cab064fb67/pkgs/applications/networking/instant-messengers/discord/disable-breaking-updates.py) that adds `SKIP_HOST_UPDATE` to `settings.json` *(in `~/Library/Application\ Support/discord`)*, so you don't get "tricked" into accidentally updating Discord on Nix and breaking your Vencord install
