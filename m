From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] udev: select by config.withSystemd
Date: Sat, 10 May 2025 17:34:00 +0000
Message-ID: <405551.r2831000528@nixpkgs.nixlore.dev>
In-Reply-To: <405551@nixpkgs.nixlore.dev>
References: <405551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405551#pullrequestreview-2831000528
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We already widely use availableOn checks in Nixpkgs for systemd.  For my own system where I can't use systemd (due to most stuff being static and using libudev-zero + mdevd, which doesn't really work well with systemd libudev), I've been thinking about defining an overlay where I override systemd to be a stub package with an empty platforms list, so the availableOn checks fail.  Would that work for your use case?

config.pulseaudio has made things quite difficult, and so I'd like to avoid more global disabling options like that in Nixpkgs, especially because there's not really anything special about systemd that justifies having an option for it that wouldn't also apply to tens or hundreds of other packages.
