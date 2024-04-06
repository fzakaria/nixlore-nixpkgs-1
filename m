From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dwarf-fortress: update to 50
Date: Sat, 06 Apr 2024 08:00:00 +0000
Message-ID: <300402.c2041009621@nixpkgs.nixlore.dev>
In-Reply-To: <300402@nixpkgs.nixlore.dev>
References: <300402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300402#issuecomment-2041009621
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ncfavier

The audio problem was unfortunately extremely complicated, despite just having to do with fmod being broken. Since Dwarf Fortress loads the fmod plugin if it can find it, and we link it into the data directory, we needed a new system to pass nixpkgs-specific options to the Dwarf Fortress wrapper so we don't link fmod if we don't want it (now the default; we can set `NIXPKGS_DF_OPTS=fmod` if we really want it). Of course, there are tests for this behavior now.

Along the way, I discovered a bunch of ambient paths in the dfhack wrapper, so had to fix that too, with another wrapper. Also unfortunately, the dfhack initscript assumes that the script directory is the one we want to be in, so I had to make a .dfhackrc in the dfhack build that cd's back into `NIXPKGS_DF_HOME` so things actually load. One more step to the Rube Goldberg; luckily dfhack appears to allow a distro packaging specific dfhackrc (basically) in addition to looking at ~/.dfhackrc.

Finally, I made sure we had permission from Tarn Adams to package v50, since the last time we asked was 14 years ago, and v50 was also released on Steam. He was fine with it continuing to be packaged; the email is in the df_permission folder along with the previous one.

The upshot is that audio with SDL2_mixer works now. Oy.
