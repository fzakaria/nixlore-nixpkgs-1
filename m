From: "ahydronous" <ahydronous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd's out-of-memory killer (`oomd`) is turned on, despite kernel OoM killer (`mglru`) also being enabled on kernels past 6.2 (NixOS 24.05+)
Date: Thu, 29 Aug 2024 14:18:15 +0000
Message-ID: <338175.c2317824701@nixpkgs.nixlore.dev>
In-Reply-To: <338175@nixpkgs.nixlore.dev>
References: <338175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338175#issuecomment-2317824701
X-GitHub-Login: ahydronous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.kernel.org/admin-guide/mm/multigen_lru.html

> Users can write N to min_ttl_ms to prevent the working set of N milliseconds from getting evicted. The OOM killer is triggered if this working set cannot be kept in memory. In other words, this option works as an adjustable pressure relief valve, and when open, it terminates applications that are hopefully not being used.

Technically its a feature built on top of MLGRU + OOM killer, but I felt like I didn't need to be pedantic. Ah well.
