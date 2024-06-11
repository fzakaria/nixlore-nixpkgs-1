From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error 'Timed out waiting for device' on boot using `boot.initrd.systemd.enable = true`
Date: Tue, 11 Jun 2024 17:37:57 +0000
Message-ID: <306645.c2161290281@nixpkgs.nixlore.dev>
In-Reply-To: <306645@nixpkgs.nixlore.dev>
References: <306645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306645#issuecomment-2161290281
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yea, this was a systemd issue that has been (mostly) fixed in https://github.com/systemd/systemd/pull/32043. It clears the efi variable on boot so the issue only happens once. Not perfect, but it's hard to imagine any way to do better, since there's no reason to disbelieve the efi variable in the first place.
