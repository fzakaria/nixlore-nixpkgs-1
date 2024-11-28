From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nexusmods-app doesn't create .desktop file
Date: Thu, 28 Nov 2024 18:51:11 +0000
Message-ID: <359833.c2506648788@nixpkgs.nixlore.dev>
In-Reply-To: <359833@nixpkgs.nixlore.dev>
References: <359833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359833#issuecomment-2506648788
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you ever had the nexusmods app installed before? Or has it been updated recently?

Currently they make breaking changes every update, so if there is any existing config left over from running the app in the past it will cause it to crash with no user-facing error message.

See [Why do I have to uninstall everything to update the app?](https://nexus-mods.github.io/NexusMods.App/users/faq/#why-do-i-have-to-uninstall-everything-to-update-the-app).

This shouldn't affect whether it has a desktop entry though.

---

For the desktop entry, have you tried refreshing the desktop entry database? This is done using `update-desktop-database` which is in the `desktop-file-utils` package. Alternatively, restarting or re-logging in should also work.

- Are you installing with nixos, home-manager, `nix profile`, etc?
- If using a configuration, are you activating it (e.g. `nixos-rebuild switch`)
- Does the desktop file show up in `/var/run/current-system/sw/share/applications/`? (for nixos)
