From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: GNOME Settings Power Mode doesn't do anything?
Date: Tue, 24 Oct 2023 20:26:24 +0000
Message-ID: <263008.c1777983156@nixpkgs.nixlore.dev>
In-Reply-To: <263008@nixpkgs.nixlore.dev>
References: <263008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263008#issuecomment-1777983156
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> intel_pstate

If you are using [PState drivers](https://www.kernel.org/doc/html/v6.5/admin-guide/pm/intel_pstate.html), then traditional governors will behave in a completely different way.
TL;DR, there is no point in changing the regular governor.

The file you will be interested with in `/sys` (and that `power-profiles-daemon` will change) is `energy_performance_preference`.
It can only be changed if the regular governor is `powersave` ([`power-profiles-daemon` will do that automatically](https://gitlab.freedesktop.org/hadess/power-profiles-daemon/-/blob/main/README.md?ref_type=heads#operations-on-intel-based-machines)).

> However, after a reboot it started working!

You probably set the regular governor to `performance`.
