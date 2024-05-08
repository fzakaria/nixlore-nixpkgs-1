From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add support for soft-reboot
Date: Wed, 08 May 2024 08:39:55 +0000
Message-ID: <309911.c2100061410@nixpkgs.nixlore.dev>
In-Reply-To: <309911@nixpkgs.nixlore.dev>
References: <309911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309911#issuecomment-2100061410
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moving this back to draft. This needs to cook a bit more.

But just keeping this PR around for notes and feedback

I just realized a pretty serious defect:

soft-reboot re-execs into `SYSTEMD_BINARY_PATH`   (Or into `/run/nextroot/$SYSTEMD_BINARY_PATH` if it exists) (https://github.com/systemd/systemd/blob/18303adcd3a9b16339008b5fa909a7c09247072d/src/core/main.c#L1942)

but we set `SYSTEMD_BINARY_PATH=/run/current-system/systemd/lib/systemd` https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/systemd/default.nix#L799

which  means soft-reboot doesn't execute the new systemd version but into the old one.

Maybe we _do_ need to do the `/run/nextroot` population instead
