From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd's out-of-memory killer (`oomd`) is turned on, despite kernel OoM killer (`mglru`) also being enabled on kernels past 6.2 (NixOS 24.05+)
Date: Thu, 29 Aug 2024 14:20:21 +0000
Message-ID: <338175.c2317848139@nixpkgs.nixlore.dev>
In-Reply-To: <338175@nixpkgs.nixlore.dev>
References: <338175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338175#issuecomment-2317848139
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anyway, the whole purpose of oomd is to trigger _before_ the kernel OOM killer, because the kernel OOM killer triggers at the last possible moment, which is not something you want on most systems. Also, our default config doesn't even enable oomd to take action against units, so your entire point is moot. That said, we're likely going to enable it by default eventually, and this will still be a good idea.
