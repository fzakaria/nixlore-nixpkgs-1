From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tor-browser segfaults when saving an image on wayland
Date: Sat, 27 Apr 2024 15:28:19 +0000
Message-ID: <307095.c2080906059@nixpkgs.nixlore.dev>
In-Reply-To: <307095@nixpkgs.nixlore.dev>
References: <307095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307095#issuecomment-2080906059
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to match the description of upstream bug: https://bugzilla.mozilla.org/show_bug.cgi?id=1829863
However it's quite old and there hasn't been any recent activity.

Further looking into it, I found [an old Tor Browser issues](https://gitlab.torproject.org/tpo/applications/tor-browser/-/issues/30587) that lead me to `/org/gtk/settings/file-chooser` in dconf:
Checking the `window-size` in that dconf path, I see a value that's clearly way larger than my screen resolution: `(1231, 1283135)`. Resetting this to the default `(-1, -1)` does fix the issue for Firefox, but not for Tor Browser.

So, for some reason when opening the file chooser from Tor Browser or Mullvad Browser that value gets set incorrectly.

That's not a solution yet, but at least there is no need to reset the entire dconf anymore.
