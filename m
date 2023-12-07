From: "ryze312" <ryze312@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild` failed to run in rescue USB `chroot` when `sudo` is not installed (used `doas` instead)
Date: Thu, 07 Dec 2023 22:46:59 +0000
Message-ID: <268134.c1846225194@nixpkgs.nixlore.dev>
In-Reply-To: <268134@nixpkgs.nixlore.dev>
References: <268134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268134#issuecomment-1846225194
X-GitHub-Login: ryze312
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Encountering the same issue on unstable channel, removing `"${maybeSudo[@]}"` or replacing it with `doas` causes it to fail with
```
building the system configuration...
'/nix/store/v4ymdm28ycahb7c6s5jpgaw9jvb23lr3-system-path/bin/busctl --json=short call org.freedesktop.systemd1 /org/freedesktop/systemd1 org.freedesktop.systemd1.Manager ListUnitsByPatterns asas 0 0' exited with value 1 at /nix/store/656162gvsjii70n248ksg8yxmdh7apaw-nixos-system-hostname-24.05.20231129.e92039b/bin/switch-to-configuration line 145.
warning: error(s) occurred while switching to the new configuration
```
