From: "ThePuzzlemaker" <ThePuzzlemaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musescore: 4.3.2 -> 4.4.0
Date: Sun, 01 Sep 2024 03:16:30 +0000
Message-ID: <337764.c2323143452@nixpkgs.nixlore.dev>
In-Reply-To: <337764@nixpkgs.nixlore.dev>
References: <337764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337764#issuecomment-2323143452
X-GitHub-Login: ThePuzzlemaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few other things are broken in my testing:
- Upstream bug perhaps worth putting a patch for: Menu bar is broken on Qt 6.5+ (see https://github.com/musescore/MuseScore/issues/24097, fix with https://github.com/musescore/MuseScore/pull/24326; applying this patch worked for me) -- update: looks like a lot of docks are broken too
- Trying to open a file dialog leads to a GLib error about schemas: `(mscore:1480661): GLib-GIO-ERROR **: 21:53:17.128: No GSettings schemas are installed on the system`. This may be an issue with weirdly grafting this back onto release-24.05 though so keep that in mind

Thanks for your work, the rest looks good!
