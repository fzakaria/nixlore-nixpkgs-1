From: "gtebbutt" <gtebbutt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Request: ability to set password expiry / `sp_lstch` / `sp_max` alongside `users.users.<name>.initialPassword`
Date: Wed, 05 Mar 2025 11:08:56 +0000
Message-ID: <387268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387268
X-GitHub-Login: gtebbutt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The intention is to be able to create new user accounts declaratively, with an initial temp password to allow them to log in, but then ensuring that each user sets a new password that's private to them on first login. Having the ability to set it only against `users.users.<name>.initialPassword` would also be an advantage to prevent passwords from being expired again on system rebuilds after the users have changed them.

Basically the same underlying config as `users.users.<name>.expires` but just forcing a password change rather than disabling the whole account. It looks like it should be relatively straightforward to implement [here](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/update-users-groups.pl#L297), either with a boolean flag that sets `sp_lstch` to zero, or with a date string to set the number of days for `sp_max`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/387268
