From: "mdonoughe" <mdonoughe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam, xivlauncher: Time in game for FFXIV (XIVLauncher) and FFXI (steam) is incorrectly reported
Date: Sat, 12 Jul 2025 20:01:18 +0000
Message-ID: <279893.c3066010773@nixpkgs.nixlore.dev>
In-Reply-To: <279893@nixpkgs.nixlore.dev>
References: <279893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279893#issuecomment-3066010773
X-GitHub-Login: mdonoughe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was also having this problem with proton. I found that the NixOS `TZDIR` environment variable was being propagated into Steam's containers which store their zoneinfo database at `/usr/share/zoneinfo` instead, and the NixOS `/etc/zoneinfo` was not visible to processes running in those containers. Setting `extraEnv.TZDIR = "/usr/share/zoneinfo";` in my steam overrides seems to have fixed it for me.
