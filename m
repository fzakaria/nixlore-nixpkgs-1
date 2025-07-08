From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: fix run0 failing to run commands
Date: Tue, 08 Jul 2025 12:47:25 +0000
Message-ID: <419588.c3048813981@nixpkgs.nixlore.dev>
In-Reply-To: <419588@nixpkgs.nixlore.dev>
References: <419588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419588#issuecomment-3048813981
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hello! I did some digging into run0, and the the fix you propose is infact correct/sane/dare I say secure. However, I think its not put in the correct place - I feel that we need a `security.run0.enable` option which would then install the systemd-run0 pam service, and provide an interface to fine tune pam settings (say security.run0.pamSettings = {} which gets passed to the pam module)
>
> Please let me know what you think - given the recent sudo+chroot situation I think there will be more interest in run0 as it is the only non-setuid solution.

I think that makes sense, although I do have one concern. If I set `security.sudo.enable` to `false` and I try to run `sudo`, then I’ll get a command not found error. If I were to set `security.run0.enable` to `false` and I try to run `run0`, then I would expect to also get a command not found error. Making `security.run0.enable` work like that is going to be tricky though. At the moment, `run0` is located in `${pkgs.systemd}/bin/run0`, so the `run0` command will be on your `PATH` as long as you have `pkgs.systemd` installed.

One idea for working around this issue would be to remove `run0` from the `systemd` package’s `out` output and to add a new `run0` output to the `systemd` package. Then, we could make it so that `systemd.run0` only gets added to `environment.systemPackages` if `security.run0.enable` is set to `true`.

What do you guys think? Does that all sound reasonable?
