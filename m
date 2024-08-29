From: "ahydronous" <ahydronous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd's out-of-memory killer (`oomd`) is turned on, despite kernel OoM killer (`mglru`) also being enabled on kernels past 6.2 (NixOS 24.05+)
Date: Thu, 29 Aug 2024 14:25:45 +0000
Message-ID: <338175.c2317868109@nixpkgs.nixlore.dev>
In-Reply-To: <338175@nixpkgs.nixlore.dev>
References: <338175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338175#issuecomment-2317868109
X-GitHub-Login: ahydronous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> because the kernel OOM killer triggers at the last possible moment,

That's the point of `min_ttl_ms`, making that tunable. The kernel documentation points to `1000` being a good base value (they refer to <100ms jank being unnoticeable by humans, so perhaps 1 = 0.1 millisecond), and give the suggestion of `3000` as another value that will reduce jank at the cost of more premature OOM kills.
That's also why I brought this up.

I'm not sure at what value OOM kills would be at the same memory pressure that `systemd-oomd` chooses to evict, but if you'd want consistency in experience you could just set it to that. And now you're no longer killing process groups :)
