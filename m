From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: make it easier to override Persistent setting of timers
Date: Fri, 21 Feb 2025 14:32:16 +0000
Message-ID: <373318.c2674707460@nixpkgs.nixlore.dev>
In-Reply-To: <373318@nixpkgs.nixlore.dev>
References: <373318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373318#issuecomment-2674707460
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @Ma27 that these options aren't great when it's quite simple to change this in your config. It adds eval time (trivial for one, not for many), and it clutters the search.nixos.org result without being exhaustive for the available options. In order to set these, you'd still have to add three lines of config regardless.

I wanted to propose removing the persistence by default, but depending on the system that could mean that these timers may *never* run, which is less than ideal. For simplicity I think we should not add any options, but instead update `timerConfig.Persistent = lib.mkDefault true` so it doesn't need to be force overridden. Otherwise we'd need to consider adding [OnBootSec](https://www.freedesktop.org/software/systemd/man/latest/systemd.timer.html#OnActiveSec=) or conditionals, and that is just adding more complexity. Thoughts?
