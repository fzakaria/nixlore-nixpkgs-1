From: "dpk" <dpk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: System service packages should not depend on `systemd` on non-NixOS Linux platforms
Date: Mon, 29 Jul 2024 08:19:00 +0000
Message-ID: <330821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330821
X-GitHub-Login: dpk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When installing packages which are usually long-running system services on Linux (I have tried `postgres_16`, `mariadb`, `apacheHttpd`, `redict`, `postfix`), very often they bring along `systemd` or `systemd-minimal` as dependencies or transitive dependencies. I assume nobody notices this on NixOS because it’s already part of the base system managed by NixOS and thus already installed.

On non-NixOS Linux platforms this is annoying for one or maybe two reasons:
1. on systems that already manage services using their own version of systemd, I almost certainly want to the OS-managed systemd to run these services, not the version in Nix, otherwise I have two separate systemd processes for no reason. (I have no idea if that even works!)
2. on systems such as Void (currently my preferred Linux distribution) which eschew systemd for more lightweight solutions making it more practical to use them in containers etc., I don’t want systemd at all. That’s the whole reason I picked this type of OS.

The mentioned packages do not intrinsically depend on `systemd` to work; on Darwin they obviously have no `systemd` dependency. There *may* be some other reason they depend on `systemd` on Linux, but this seems very doubtful to me personally, considering they install fine through `xbps` on Void which doesn’t have `systemd`.

This is not consistent across all ‘service’ type packages. Packages which can be long-running services but don’t drag in `systemd` or `systemd-minimal` on Linux include `lighttpd`, `caddy`, `cockroachdb-bin`, `opensearch`, … (this is not a scientific survey, I just tried some packages I thought of).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/330821
