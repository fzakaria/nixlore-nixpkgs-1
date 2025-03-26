From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin.dtrace: init at 411
Date: Wed, 26 Mar 2025 18:27:11 +0000
Message-ID: <392918.c2755399092@nixpkgs.nixlore.dev>
In-Reply-To: <392918@nixpkgs.nixlore.dev>
References: <392918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392918#issuecomment-2755399092
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it just a matter of avoiding the file path prefixes for the builds for the subdirectories? To unblock things without tweaking the build files too much, it would be possible to drop the dontCopyMeson and just copy the rest of the files in addition for now, right?

I was very suspicious of the meson copying being buggy since it was copying `**/meson*`, effectively, into the build directory, which would be splatting all the meson files on top of each other or so. Then I was motivated by not being blocked on a staging cycle (and general really bad build latency locally if i have to rebuild the world) to ship this (as would be required by changing the meson copying).

It is possible that I'm wrong about such bugs though.
