From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bluetooth.target is enabled even hardware.bluetooth.enable is false
Date: Sun, 11 Aug 2024 15:05:49 +0000
Message-ID: <333885.c2282790659@nixpkgs.nixlore.dev>
In-Reply-To: <333885@nixpkgs.nixlore.dev>
References: <333885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333885#issuecomment-2282790659
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bluetooth.target is part of systemd:
https://github.com/systemd/systemd/blob/main/units/bluetooth.target

And udev depends on this target:
https://github.com/systemd/systemd/blob/main/rules.d/99-systemd.rules.in#L60

The target should be installed to avoid unwanted side effects.
