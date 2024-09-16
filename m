From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MuseScore does not detect Muse Sounds Manager
Date: Mon, 16 Sep 2024 09:08:35 +0000
Message-ID: <318210.c2352375566@nixpkgs.nixlore.dev>
In-Reply-To: <318210@nixpkgs.nixlore.dev>
References: <318210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318210#issuecomment-2352375566
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (In my experience during system upgrades .desktop files are more convenient without absolute paths.)

That's my experience as well.

> but when you use File -> New, it launches another copy of MuseScore, and it does this (as is common on Linux) by executing the target of `/proc/self/exe`, which is `/nix/store/*-musescore-*/bin/.mscore-wrapped` and _this_ becomes `argv0` of the new instance of MuseScore.

Ah wow, now I understand! Thanks. It means the patch will be much more involved... Good luck with that! I wonder why upstream decided to add that "check argv[0]` in the first place.

> I have already made a fix and will make a PR out of it very soon.

The `musescore` 4.4.2 release just came out, and the build locally seem to go on OK, so I just opened https://github.com/NixOS/nixpkgs/pull/342247 - marked as a draft, waiting for your magic patch.
