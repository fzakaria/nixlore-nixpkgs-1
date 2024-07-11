From: "rolfschr" <rolfschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geoserver: add service
Date: Thu, 11 Jul 2024 13:12:51 +0000
Message-ID: <318188.c2222908557@nixpkgs.nixlore.dev>
In-Reply-To: <318188@nixpkgs.nixlore.dev>
References: <318188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318188#issuecomment-2222908557
X-GitHub-Login: rolfschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@h7x4 Thanks for your input. I have been able to use a non-/var/lib directory as you suggested using bind mounts. This works as expected. The drawback I see here is that the log files will always print `/var/lib/geoserver` as data dir (because that's what the systemd unit thinks it is). Feel free to have a look into this.

As for the jetty configuration, I spent further time reading the docs and figured one can modify the jetty properties on the command line. However, a little patch is needed. I have added it in this PR. I'm not so happy that we now have a dedicated `*.patch` file as well as a `postPatch`-`sed`-based approach. I didn't want to add a patch file (yet).

I have now several commits here which I haven't squashed yet. Please have a look into this (also @imincik) and let me know what you all think.
