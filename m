From: "evilbulgarian" <evilbulgarian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kodi wayland / cage setup unstable
Date: Wed, 17 Jan 2024 16:59:26 +0000
Message-ID: <276855.c1896223043@nixpkgs.nixlore.dev>
In-Reply-To: <276855@nixpkgs.nixlore.dev>
References: <276855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276855#issuecomment-1896223043
X-GitHub-Login: evilbulgarian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup tried that as well, but with the GBM version i was getting weird artifacts across top of screen and seemed as it was not accelerated and this in the logs `CDRMAtomic::DrmAtomicCommit - atomic commit failed: Invalid argument kodi`. Which is weird because on the same box when I was running gentoo I was using gbm version.

> Is there a particular reason why you're not using the GBM variant via `kodi-standalone`? That completely removes the need to have either Wayland or X11 running and has been significantly more stable on my side than either of the other alternatives. I'm using the following service configuration to achieve this: ``` systemd.services.kodi = let package = pkgs.kodi-gbm.withPackages (kodiPkgs: [ kodiPkgs.inputstream-adaptive kodiPkgs.netflix kodiPkgs.sendtokodi kodiPkgs.youtube ]); in { description = "Kodi media center"; wantedBy = ["multi-user.target"]; after = [ "network-online.target" "sound.target" "systemd-user-sessions.service" ]; wants = [ "network-online.target" ]; serviceConfig = { Type = "simple"; User = "kodi"; ExecStart = "${package}/bin/kodi-standalone"; Restart = "always"; TimeoutStopSec = "15s"; TimeoutStopFailureMode = "kill"; # Hardening ... }; }; ```
