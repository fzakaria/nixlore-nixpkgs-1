From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/incus: add AppArmor rules
Date: Mon, 10 Mar 2025 15:16:43 +0000
Message-ID: <386060.c2710948701@nixpkgs.nixlore.dev>
In-Reply-To: <386060@nixpkgs.nixlore.dev>
References: <386060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386060#issuecomment-2710948701
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MakiseKurisu are you interested in completing the apparmor support? I was curious so ran this against the full test suite, but the VM support isn't currently working either.

If not, we can get this merged, but it would be great to work out the remaining blockers so we can enable apparmor by default in the tests.
```
vm-test-run-incus> machine # [  159.781286] audit: type=1400 audit(1741616116.423:81): apparmor="DENIED" operation="exec" class="file" profile="incus-vm-legacy1_</var/lib/incus>" name="/nix/store/r9vdy6ssql2r7f51pwc1wyzqrd0kar12-qemu-host-cpu-only-9.2.0/bin/.qemu-system-x86_64-wrapped" pid=14051 comm="qemu-system-x86" requested_mask="x" denied_mask="x" fsuid=0 ouid=0
```
