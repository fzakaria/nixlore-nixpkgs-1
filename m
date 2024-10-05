From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch-to-configuration-ng: Tries to stop transient mount units
Date: Sat, 05 Oct 2024 16:56:02 +0000
Message-ID: <343975.c2395116776@nixpkgs.nixlore.dev>
In-Reply-To: <343975@nixpkgs.nixlore.dev>
References: <343975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343975#issuecomment-2395116776
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the nix-upgrade test in particular, I created this PR to address the failing test: https://github.com/NixOS/nixpkgs/pull/346702. The issue was that the config we were switching to had an entirely empty `/etc/fstab`, whereas the configuration being switched from did indeed have the `/nix/store` mount defined in `/etc/fstab` (as well as many other mounts). 

@ElvishJerricco on my machine, all the mounts I have defined in `/etc/fstab` and their corresponding mount units have the same values for their `IgnoreOnIsolate` and `Transient` properties (all `IgnoreOnIsolate=yes` and `Transient=no`).
