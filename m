From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/systemd/initrd:_disable_emergency_mode_if?= =?utf-8?q?_there_are_no_actions_=E2=80=A6?=
Date: Wed, 27 Mar 2024 06:05:12 +0000
Message-ID: <297222.r1962385537@nixpkgs.nixlore.dev>
In-Reply-To: <297222@nixpkgs.nixlore.dev>
References: <297222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297222#pullrequestreview-1962385537
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This doesn't make any sense. Whether or not the stage 1 `emergencyAccess` module is false has absolutely no bearing on whether or not the stage 2 emergency mode is usable. Stage 2 emergency mode only requires a password to be set for the root user. In fact, all the `boot.initrd.systemd,emergencyAccess` option does is set the root hashed password in stage 1.

Furthermore, I'm not really sure that the stage 2 `enableEmergencyMode` option really makes sense in the first place. Emergency mode isn't just about a login on the console. It's a target that allows you to configure arbitrary behavior when the system crashes.
