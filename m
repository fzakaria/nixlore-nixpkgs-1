From: "FabianRig" <FabianRig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nixos/Technitium_DNS_Server:_=E2=80=9Caccess_denied?= =?utf-8?q?=E2=80=9D_at_/var/lib/technitium-dns-server?=
Date: Fri, 02 Oct 2026 12:50:49 +0000
Message-ID: <416320.c5952733924@nixpkgs.nixlore.dev>
In-Reply-To: <416320@nixpkgs.nixlore.dev>
References: <416320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416320#issuecomment-5952733924
X-GitHub-Login: FabianRig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! One of the maintainers here, I'm trying to track this down, but so far I can't reproduce it.

**What I tested:** NixOS with systemd 261.3 and the current module from master (including the `WorkingDirectory` change from 411a110). I deleted all state (`/var/lib/private/technitium-dns-server`, `/var/log/private/technitium` and their symlinks) and started the service again. It came up fine: `blocklists/` and `zones/` were created, and the web UI was reachable. Both state and log directories end up owned by `nobody:nogroup` on disk, the same as in the Discourse report, so ownership doesn't seem to be the difference.

That suggests the failure depends on something about the affected systems. If you're hitting `Access to the path '/var/lib/technitium-dns-server/blocklists' is denied`, could you share:

1. NixOS version (`nixos-version`) and `systemctl --version`
2. How `/var` and `/var/lib` are mounted:
   ```sh
   findmnt /var
   findmnt /var/lib
   findmnt /var/lib/private
   ```
   Please also mention whether you use separate ZFS/btrfs datasets for `/var/lib`.
3. ```sh
   sudo stat -c '%A %U:%G %n' /var/lib/private /var/log/private
   sudo ls -la /var/lib /var/lib/private | grep -i technitium
   ```
4. Whether this workaround fixes it for you:
   ```nix
   systemd.services.technitium-dns-server.serviceConfig.ReadWritePaths = [
     "%S/technitium-dns-server"
     "%L/technitium"
   ];
   ```
   This explicitly marks the state and log directories as writable inside the `ProtectSystem = "strict"` sandbox. It's the main difference between the module and thave reported as working. If it fixes theproblem, I'll add it to the module.                                                                                
Thanks!
