From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/systemd: Consolidate the wantedBy of user and system units behind a autoStart boolean option
Date: Mon, 04 Nov 2024 14:14:17 +0000
Message-ID: <353371.c2454828145@nixpkgs.nixlore.dev>
In-Reply-To: <353371@nixpkgs.nixlore.dev>
References: <353371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353371#issuecomment-2454828145
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternative proposal which aligns more with what upstream does:

Give an option that `install = true / false` that  either processes the `[Install]` section (i.e. the `wantedBy`, `requiredby` optiosn)  in full or not at all.   

It's a bit of a shame that we already  use the option `enable` to `mask` units.   Otherwise I would've proposed naming it `enable`.    (aligning with the upstream terminology).

I think the term `autoStart` is too overloaded and I think we should either apply all of `wantedBy,requiredBy,upheldBy` or nothing at all.   As that is also the behaviour on other distros when enabling/disabling a unit.  and makes the option behave like how `systemctl enable/disable myunit` functions on e.g. Ubuntu
