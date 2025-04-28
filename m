From: "dominikpaulus" <dominikpaulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: "Freezing execution" when upgrading
Date: Mon, 28 Apr 2025 19:53:45 +0000
Message-ID: <375376.c2836360173@nixpkgs.nixlore.dev>
In-Reply-To: <375376@nixpkgs.nixlore.dev>
References: <375376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375376#issuecomment-2836360173
X-GitHub-Login: dominikpaulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually spent some time debugging this earlier this year and had a discussion with @ElvishJerricco on Matrix which I forgot to propagate to this bugreport. Apologies for that.

Yes, I'm pretty convinced that NFS mounts are at least one reason why my upgrades were failing.

Let me copy (not verbatim) what I wrote on Matrix before:

The part that's failing is this one here: [manager.c](https://github.com/systemd/systemd/blob/70923ed358d37e9b05d31556f1cb345e275c6f5d/src/core/manager.c#L4272-L4279).

One of the "generators" systemd is trying to start is the one here: [fstab-generator.c](https://github.com/systemd/systemd/blob/main/src/fstab-generator/fstab-generator.c).

That one calls canonicalize_mount_path on every mounted filesystem: https://github.com/systemd/systemd/blob/149e05c7e98738c5c29b4a0db71b42d56283e861/src/fstab-generator/fstab-generator.c#L859 .

That one calls chase() on every path of a mounted FS (one of them being an NFS mount in my case): https://github.com/systemd/systemd/blob/main/src/fstab-generator/fstab-generator.c#L871

Now, that one will call fstat() on the filesystem mount path (ultimately...): https://github.com/systemd/systemd/blob/main/src/basic/chase.c#L401

Now, when this code is running is in the middle of the switch-to-configuration run, which means: NetworkManager is stopped, and the system currently doesn't have any network. Accesses to NFS shared will just... hang (indefinitely).

Thus, the fstab generator will hang (indefinitely)

Now, `manager_execute_generators()` in `manager.c` will spawn the generators (including the fstab generators) with a timeout. The timeout is *a lot* larger than the timeout in `switch-to-configuration`. So the latter first fails on the console, and then systemd spits out an error message in the kernel ringbuffer 2min later or so.

I didn't yet get to actually thinking about the best solution to this problem (though I'm not convinced that systemd actually needs to call `chase()` to generate the fstab on NixOS).

Again, sorry only dumping this on the Matrix chat and not on Github :).
