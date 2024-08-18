From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/uwsm: init
Date: Sun, 18 Aug 2024 21:05:39 +0000
Message-ID: <335625.c2295389901@nixpkgs.nixlore.dev>
In-Reply-To: <335625@nixpkgs.nixlore.dev>
References: <335625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335625#issuecomment-2295389901
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kind of. Ideally we would like a config file to configure the default behaviour of uwsm, which could include:

- List of `variables` to always export (it is already implemented but reading from a config file would be better)

- An explicit `sessions-directory` just like how `lightdm` does https://github.com/NixOS/nixpkgs/blob/3a2592ce1e8c3cb79695838a8d45076b8e663e56/nixos/modules/services/x11/display-managers/lightdm.nix#L47

It `session-directory` is provided, it first searches through the `session-directory`, when executing `uwsm start Hyprland`. If not available, it falls back to the current environment.

- Shell commands to run after session is opened (optional, but would be useful)
