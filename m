From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos:_hardware.pulseaudio_=E2=86=92_services.p?= =?utf-8?q?ulseaudio?=
Date: Mon, 30 Dec 2024 15:23:56 +0000
Message-ID: <369391.c2565619106@nixpkgs.nixlore.dev>
In-Reply-To: <369391@nixpkgs.nixlore.dev>
References: <369391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369391#issuecomment-2565619106
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason, `mkRenamedOptionModule` doesn't seem to handle `mkForce` priority on an option properly. So if someone had `hardware.pulseaudio.enable = mkForce false` they get an error. Just manually switching to `services.pulseaudio` fixed it for me. 

Yes, I'm tracking master as I try to fix my flake from all the package failures :P
