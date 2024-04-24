From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rgp: 1.15.1 -> 2.0
Date: Wed, 24 Apr 2024 20:11:52 +0000
Message-ID: <278232.c2075758176@nixpkgs.nixlore.dev>
In-Reply-To: <278232@nixpkgs.nixlore.dev>
References: <278232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278232#issuecomment-2075758176
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Figuring out ways to fix `$out/opt/rgp/scripts/setup.sh` seems like a good start. That script needs to be run before the profiler can do its thing (even when using the builtin tracing support of the mesa driver!) but at least on my system every single command there fails.

* `/sys/class/drm/card0` does not exist (it's card1 for some reason but the script hardcodes card0)
* `/sys/kernel/tracing` can't be modified, even though the script uses `sudo` to attempt it
