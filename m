From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: brave
Date: Tue, 11 Feb 2025 16:23:08 +0000
Message-ID: <381132.c2651325176@nixpkgs.nixlore.dev>
In-Reply-To: <381132@nixpkgs.nixlore.dev>
References: <381132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381132#issuecomment-2651325176
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this shouldn't even happen on darwin. `pipewire` is only added to `deps`, which feeds into `rpath` and `binpath`, which are both guarded by an `isLinux` check, so you should never get `pipewire` added in on darwin.
Are you sure you've updated your channels recently? Can you share what revision your nixpkgs is on? (Seems to be 1355a0cbfeac61d785b7183c0caaec1f97361b43 from the logs.)

EDIT: also, `brave` is building successfully on `master`: https://hydra.nixos.org/job/nixpkgs/trunk/brave.aarch64-darwin

Your logs show a very old version of brave (1.69.x), as we're already on 1.75.x, you probably just need to update your inputs.
