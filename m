From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: remove explicit tmpfiles invocation
Date: Wed, 29 Nov 2023 19:28:16 +0000
Message-ID: <269983.c1832568915@nixpkgs.nixlore.dev>
In-Reply-To: <269983@nixpkgs.nixlore.dev>
References: <269983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269983#issuecomment-1832568915
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ElvishJerricco you're right I got that backwards.

This comment in stc seems to describe what is happening here: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/activation/switch-to-configuration.pl#L611

However, adding X-StopOnReconfiguration to sysinit.target doesn't seem to work. The test then hangs when stopping sysinit.target.

I think the easiest solution, unless maybe @dasJ shows us the way towards stc enlightenment, is to just execute systemd-sysusers in an (re-)activationScript, however cursed that may be.
