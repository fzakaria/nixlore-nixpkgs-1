From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libspiel: init at 1.0.3
Date: Fri, 30 May 2025 21:01:31 +0000
Message-ID: <372795.r2882102250@nixpkgs.nixlore.dev>
In-Reply-To: <372795@nixpkgs.nixlore.dev>
References: <372795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372795#pullrequestreview-2882102250
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

a few things i managed to test of this draft:

- few small syntax errors
- `speech-provider-piper` not building yet
- issues using `spiel-installer`

on `spiel-installer`, my attempt has been as follows:

- add `services.flatpak.enable = true;` to get the UI to show
- follow their [flatpak cli instructions](https://project-spiel.org/install.html#command-line-installation), among which a (left implicit):
  - `flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo`
  - `flatpak install org.freedesktop.Platform` (even just for `ai.piper.Speech.Provider`)
  - `flatpak install org.gnome.Platform/x86_64/47` (for `org.project_spiel.SpielIt`)
- find its service file at `~/.local/share/flatpak/exports/share/dbus-1/services/ai.piper.Speech.Provider.service` to contain a reference to `/app/bin/speech-provider-piper`, which (after it's packaged) may need reproducing/patching somehow
- booting `org.project_spiel.SpielIt` as per its desktop entry, pressing the play button fails, with the command-line complaining `No voice available!`
