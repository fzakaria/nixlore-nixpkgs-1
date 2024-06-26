From: "michaelfranzl" <michaelfranzl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirtd NSS module not working (nscd, nsncd, libnss, libc)
Date: Wed, 26 Jun 2024 14:30:13 +0000
Message-ID: <322022.c2191861084@nixpkgs.nixlore.dev>
In-Reply-To: <322022@nixpkgs.nixlore.dev>
References: <322022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322022#issuecomment-2191861084
X-GitHub-Login: michaelfranzl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `mkBefore` (prio 500), there would be no slot left between `libvirt` and `resolve` (prio 501) to insert other modules; this would go against the Open-Closed Principle. I would choose priority 450 so that there is enough space on both sides; or even 430 because it's conceptually closer to `mymachines` than to `resolve`. Choosing a prio would also be explicit, which is good. It would also be consistent with other `nssDatabase` modules who also picked and coded a priority explicitly.
