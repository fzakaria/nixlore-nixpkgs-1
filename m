From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-gnome-theme: init at 131
Date: Fri, 01 Nov 2024 14:51:58 +0000
Message-ID: <347611.c2452006648@nixpkgs.nixlore.dev>
In-Reply-To: <347611@nixpkgs.nixlore.dev>
References: <347611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347611#issuecomment-2452006648
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Should install scripts be added as well? I think they only affect home directory.

The install scripts would add store path references to the config, right? Then they would need to be re-run whenever they get garbage collected.

> * Maybe add `version` and `hash` arguments for easier override (in case someone need other version of the theme for an older Firefox). Please give me your opinion.

Can always use normal override mechanisms.

> * Maybe there should be home-manager module (`programs.firefox-gnome-theme`) for easier usage. I don't know what can be done via system configuration, so give me your opinion.

There is a way to set `about:config` values system-wide. Not sure about userChrome.

> * Just a question: `cp` and `install` are used during the `installPhase` so can this package's platforms be set to all? Or should the `installPhase` be moved to `buildPhase`?

You can set `dontBuild = true` then.
