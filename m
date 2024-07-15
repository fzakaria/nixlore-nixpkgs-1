From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] incus: 6.2.0 -> 6.3.0
Date: Mon, 15 Jul 2024 12:42:39 +0000
Message-ID: <326620.c2228416478@nixpkgs.nixlore.dev>
In-Reply-To: <326620@nixpkgs.nixlore.dev>
References: <326620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326620#issuecomment-2228416478
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This file was added, and the logic around edk2 firmware detection changed, breaking our virtual machine support. You can see this by building `incus.passthru.tests.virtual-machine`. Until resolved, I'm marking this as a draft.

 https://github.com/lxc/incus/blob/v6.3.0/internal/server/instance/drivers/edk2/driver_edk2.go

It appears they renamed the OVMF env var to. `INCUS_EDK2_PATH` so this needs to be changed. <https://github.com/NixOS/nixpkgs/blob/eabadeb83e23eefedd91fe81ffa31349764247fa/nixos/modules/virtualisation/incus.nix#L112>
