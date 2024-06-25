From: "michaelfranzl" <michaelfranzl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirtd NSS module not working (nscd, nsncd, libnss, libc)
Date: Tue, 25 Jun 2024 05:52:40 +0000
Message-ID: <322022.c2188034670@nixpkgs.nixlore.dev>
In-Reply-To: <322022@nixpkgs.nixlore.dev>
References: <322022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322022#issuecomment-2188034670
X-GitHub-Login: michaelfranzl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your viewpoints.

> So, as long as resolved can be reached, none of the other NSS modules will be consulted.

This is indeed how NixOS currently writes `nsswitch.conf`, but this explicitly and practically prevents all current _and future_ resolving methods other than `resolved`, which cannot be the goal.

But I might have found the original reason for coding it like this in NixOS. From `man nss-resolve` (my emphasis):

> To activate the NSS module, add "resolve [!UNAVAIL=return]" to the line starting with "hosts:" in /etc/nsswitch.conf. Specifically, it is recommended to place "resolve" early in /etc/nsswitch.conf's "hosts:" line. It should be **before the "files" entry, since systemd-resolved supports /etc/hosts internally**, but with caching. **To the contrary, it should be _after_ "mymachines", to give hostnames given to local VMs and containers precedence over names received over DNS.** Finally, we recommend placing "dns" somewhere after "resolve", to fall back to nss-dns if systemd-resolved.service is not available.

So far, NixOS got that right: `mymachines` is before the `resolved` module. However, the `libvirt` module is conceptually very close -- or even identical -- to `mymachines` (because "hostnames given to local VMs"). So I would argue that the "workaround" that you suggested is the actual solution that should be permanently implemented in NixOS, iow. that `libvirt` and `libvirt_guest` should be right next to `mymachines`. Note that the man page (just) recommends "early" and means with this "before the 'files' entry", but it does not insist on being first or excluding other modules.

That internal domains take precedence over the DNS is pretty much expected.
