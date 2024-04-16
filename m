From: "HannesGitH" <HannesGitH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vdhcoapp: init at 2.0.19
Date: Tue, 16 Apr 2024 23:04:45 +0000
Message-ID: <300051.c2060047867@nixpkgs.nixlore.dev>
In-Reply-To: <300051@nixpkgs.nixlore.dev>
References: <300051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300051#issuecomment-2060047867
X-GitHub-Login: HannesGitH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @HannesGitH Im pretty new, so maybe i missed something, but when i test it with nixpkgs-review, the companion app is not detected by default. I have to run `vdhcoapp install` by hand to register it. Maybe that is happening automatically if its installed in a nixos config, but if not thats something that should be changed before merging this. Users shouldnt have to run a command by hand to have the software they installed be setup properly.

Unfortunately running vdhcoapp install from within the derivation is not really possible as Shawn explained [here](https://github.com/NixOS/nixpkgs/pull/300051#discussion_r1564635579) but if it's installed via the config, and your browser (either Firefox chrome(ium) or edge) is as well, it should work out of the box

For non standard installs I think there is no easy way. The manifest will be placed at `${pkgs.vdhcoapp}/lib/mozilla/native-massaging-hosts` which could be added to the native massaging hosts in your non standard Firefox fork for example (in its config). (That would be the nix/declarative way, otherwise on non nixos with otherwise managed standard browsers, running vdhcoapp install seems like the easiest way)
