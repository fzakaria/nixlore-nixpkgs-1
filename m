From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: enabling system.etc.overlay = true throws away everything in /etc like /etc/ssh/known_hosts and /etc/shadow. Locking you out
Date: Fri, 26 Dec 2025 22:29:01 +0000
Message-ID: <319524.c3693431264@nixpkgs.nixlore.dev>
In-Reply-To: <319524@nixpkgs.nixlore.dev>
References: <319524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319524#issuecomment-3693431264
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we need an automatic mechanism to migrate from the scripted `/etc` to the overlay. Otherwise, we can never make the overlay the default and deprecate the scripted backend. It would also be nice to support switching back to the scripted backend in case a user has problems running the overlay. Here are some ideas:

We can use `/etc` (from the actual filesystem) as the upper dir when creating the overlay. This automatically solves the downgrade case: When NixOS boots into a config using the scripted backend, it will set up the necessary symlinks in `/etc` and leave the other files (which are mutations from the upper dir) intact.

The upgrade case needs a little more. We need to automatically clean up anything that would already be present in the lower dir. And we may need to go further, cleaning up any symlinks that _were_ created by the scripted backend but are no not present in the lower dir of the new generation. As referenced above, any modifications to the upper dir need to happen _before_ the overlay is mounted. This sanitization process could run in stage 1 on every boot, or it could be enabled by a special migration option.

For convenience, we can bind-mount `/etc` somewhere else (e.g. `/run/nixos-etc-mutations`) before mounting the overlay on top of it, so that the upper dir can still be accessed. I think it would be best to make the upper bind mount read-only, so that users do not corrupt their overlay on a running system.

Finally, we need to maintain compatibility for existing users of `system.etc.overlay`. We could auto-detect `/.rw-etc/upper` and migrate its contents to `/etc`, or we could add special migration options and leave warnings in for a release to get users to switch. (Or both, with an option to enable the automatic migration.)

[EDIT] There is another benefit of using `/etc` as the upper dir. When a user follows the manual procedure outlined in the comments above, they end up with their old `/etc` hidden under the overlay mount, with no easy way to clean it up. If we use `/etc` itself as the upper, then nothing is ever copied or hidden.
