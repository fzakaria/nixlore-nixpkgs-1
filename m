From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Support setting machineId
Date: Tue, 21 Nov 2023 17:25:24 +0000
Message-ID: <268995.c1821351613@nixpkgs.nixlore.dev>
In-Reply-To: <268995@nixpkgs.nixlore.dev>
References: <268995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268995#issuecomment-1821351613
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This ID uniquely identifies the host. It should be considered "confidential", and must not be exposed in untrusted environments, in particular on the network.
> 
> do you know the details on that?

I'm not aware of anything in systemd itself which relies on `machine-id` being secret (and I've looked for such a thing before).

Theoretically, putting `machine-id` in the kernel's cmdline is more exposure than the current situation (with `/etc/machine-id` on the FS) and I'll happily rewrite this to use `environment.etc` if that's preferred.  The reason I set it through cmdline in the first place was so distinct machines with otherwise-identical config share more drvs (which is somewhat helpful in network-boot contexts etc.)

> > The machine ID is usually generated from a random source during system installation or first boot and stays constant for all subsequent boots. Optionally, for stateless systems, it is generated during runtime during early boot if necessary.
>
> We should make sure systemd is able to write to this during installation / first boot, but putting it into NixOS configuration sounds wrong.
>
> For the special usecases where it's desired to set this via kernel cmdline, we already have the cmdline config option, but I wouldn't encourage further to set this.

Are “impermanent” / root-on-tmpfs systems such a special usecase?  I made the PR because someone asked me to upstream that option (which I wrote in my config monorepo some years ago) and it seems to be a common pitfall for impermanent systems.

It causes unexpected behavior with the journal, among other things: every boot gets a different `machine-id` so `journalctl` does not show previous boots by default, etc.
