From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/navidrome: add user/group options, ensure dirs exist/are valid & format changes
Date: Tue, 11 Jun 2024 20:41:43 +0000
Message-ID: <288687.c2161571195@nixpkgs.nixlore.dev>
In-Reply-To: <288687@nixpkgs.nixlore.dev>
References: <288687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288687#issuecomment-2161571195
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke my navidrome (caused it to stop using the existing database) -- since it ensures the existence of `/var/lib/navidrome` as a directory, systemd will no longer create it as a symlink (outside the unit's namespace) or bind mount (inside the unit's namespace). I've worked around this by setting `systemd.tmpfiles.settings.navidromeDirs = lib.mkForce {};`. Do you have any sensible ideas how we can do this without breaking existing setups that rely on systemd's StateDirectory behaviour?

EDIT: it looks like I've misdiagnosed the failure; removing the tmpfiles settings doesn't fix the problem. I'm not sure why exactly it's not using the data in `/var/lib/private/navidrome` any more...
