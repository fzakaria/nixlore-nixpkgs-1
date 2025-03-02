From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dvrescue: init at 24.07
Date: Sun, 02 Mar 2025 13:59:37 +0000
Message-ID: <386357.c2692746371@nixpkgs.nixlore.dev>
In-Reply-To: <386357@nixpkgs.nixlore.dev>
References: <386357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386357#issuecomment-2692746371
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like many of the secondary utilities are bash scripts. It seems like most try to find `mediainfo` and `ffmpeg` using `which`, although it seems like they first check `MEDIAINFO_PATH` and `FFMPEG_PATH` envvars.

`dvplay` at least also seems to look for a font to use in `/usr/share`, but there is a similar `DEFAULTFONT` envvar.

I'm not sure yet whether it would make more sense to `wrapProgram` a bunch of bash scripts for an envvar or patch them to set it.

`dvplay` seemingly supports arguments as well to specify the paths for `ffmpeg` and `mediainfo`, but not the font.
