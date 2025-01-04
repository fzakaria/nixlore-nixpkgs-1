From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox*: fix collisions due to identical `binaryName`
Date: Sat, 04 Jan 2025 21:44:17 +0000
Message-ID: <294971.c2571419481@nixpkgs.nixlore.dev>
In-Reply-To: <294971@nixpkgs.nixlore.dev>
References: <294971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294971#issuecomment-2571419481
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A related issue: if the Firefox `binaryName` doesn't match the name of the .desktop file we create for it, some things get janky.

(I use `firefox-devedition`, and the media controls in GNOME Shell show ‘Mozilla firefox’, with that casing, as the name of the application playing audio. The culprit on Firefox's side seems to be [`MPRISServiceHandler::InitIdentity`](https://searchfox.org/mozilla-central/rev/4f2372638478a8b66ba467867d764ad6cdb16a5d/widget/gtk/MPRISServiceHandler.cpp#447), which sets `mDesktopEntry` from the remoting name. But if that name is `"firefox"` and the vanilla Firefox package isn't installed, GNOME Shell can't find a matching .desktop file and [falls back](https://gitlab.gnome.org/GNOME/gnome-shell/-/blob/50ce1fcee78940373e5d27a5db3d6af51ec14b3e/js/ui/mpris.js#L229) to using the identity string, which is generated as `"Mozilla firefox"` in that same `InitIdentity` function.)

Given the state of this PR, I'll probably be opening a new one to resolve my issue, but if anyone subscribed here has input on how that gets done it'd be welcome.
