From: "karantan" <karantan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Maximum allocated gid is 999
Date: Wed, 27 Aug 2025 14:57:48 +0000
Message-ID: <318025.c3228560155@nixpkgs.nixlore.dev>
In-Reply-To: <318025@nixpkgs.nixlore.dev>
References: <318025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318025#issuecomment-3228560155
X-GitHub-Login: karantan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just encountered this problem when trying to upgrade from NixOS 24.05 to 25.05. The upgrade looks like it did went through but the rebuild failed.

```bash
/nix/store/7sb1nkpf82nb5kj7qc4bbqkwj1l1mdv9-update-users-groups.pl: out of free UIDs or GIDs
Activation script snippet 'users' failed (255)
...
Failed to run activate script
reloading user units for root...
restarting sysinit-reactivation.target
the following new units were started: set-disk-quotas.service
warning: error(s) occurred while switching to the new configuration
Error: Process completed with exit code 1.
```

I've also found older related issue: https://github.com/NixOS/nixpkgs/issues/26788

I think I've fixed it by removing gid and uid files:

```bash
cp /var/lib/nixos/uid-map{,.bak} 2>/dev/null || true
cp /var/lib/nixos/gid-map{,.bak} 2>/dev/null || true
rm -f /var/lib/nixos/uid-map /var/lib/nixos/gid-map
```

Rebuild now succeeds and I haven't noticed any problems (yet).
