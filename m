From: "ahydronous" <ahydronous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd's out-of-memory killer (`oomd`) is turned on, despite kernel OoM killer (`mglru`) also being enabled on kernels past 6.2 (NixOS 24.05+)
Date: Thu, 29 Aug 2024 14:39:09 +0000
Message-ID: <338175.c2317911745@nixpkgs.nixlore.dev>
In-Reply-To: <338175@nixpkgs.nixlore.dev>
References: <338175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338175#issuecomment-2317911745
X-GitHub-Login: ahydronous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> killing process groups is generally good

Is it?
Two examples that immediately jump to mind are a browser and shells. If for some reason the browser doesn't catch a tab going crazy, `oomd` could kill your browser process group taking all tabs with it. And any shell action that does `fork()` without `setpgid` / `setsid` (tbh, not sure how rare that is) means that anything in the process group of the parent shell gets nuked.

Thank you for the extra info btw mweinelt! Does this mean that `oomd` is currently doing nothing and basically spinning its wheels?
