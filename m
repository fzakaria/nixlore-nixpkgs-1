From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_xanmod, linux_xanmod_latest: add update script
Date: Fri, 25 Apr 2025 06:02:39 +0000
Message-ID: <401636.c2829451789@nixpkgs.nixlore.dev>
In-Reply-To: <401636@nixpkgs.nixlore.dev>
References: <401636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401636#issuecomment-2829451789
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've noticed that `passthru.updateScript` doesn't propagate to `linux_xanmod` and `linux_xanmod_latest`, but this is the case for all kernels, not just Xanmod (which needs to be added to [manual-config.nix](https://github.com/NixOS/nixpkgs/blob/f6b308c2f2fa73649a21d7a56e97138c8c205505/pkgs/os-specific/linux/kernel/manual-config.nix#L185-L205) and I already had some success doing so).

So to test this, one would just need to run:
- `./update-xanmod.sh <VARIANT>`  from the same directory as the file, or
-  `pkgs/os-specific/linux/kernel/update-xanmod.sh <VARIANT>`
