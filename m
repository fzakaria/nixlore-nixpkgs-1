From: "tomeon" <tomeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] `loginctl` user lingering configuration revisited
Date: Sat, 21 Oct 2023 20:23:57 +0000
Message-ID: <261319.c1773913751@nixpkgs.nixlore.dev>
In-Reply-To: <261319@nixpkgs.nixlore.dev>
References: <261319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261319#issuecomment-1773913751
X-GitHub-Login: tomeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Yarny0 -- thanks for catching the boot-time issue.  I've added fallback lingering management methods to `update-users-groups.pl`, and added cases to the `user-lingering.nix` test to exercise these routines on initial boot and on reboot.  I've also added `user-lingering.nix` to `all-tests.nix`, so thanks for that as well.

_Re_ managing user lingering in an activation script: I implemented it like that in order to hook into the existing user creation and deletion logic.  I suppose it would be possible to make `update-users-groups.pl` write out a user lingering manifest to (say) `/var/lib/nixos/user-lingering`, along the lines of `/var/lib/nixos/{auto-subuid-map,declarative-groups,declarative-users,gid-map,uid-map}`.  Though presumably this approach is susceptible to concerns about the presence of the file path at boot time and its persistence at later stages, as with `/var/lib/systemd/linger`.  Other options include removing features (e.g. only managing user lingering when `users.mutableUsers` is disabled).
