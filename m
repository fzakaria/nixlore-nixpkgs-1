From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Perlless Activation
Date: Fri, 17 May 2024 21:14:08 +0000
Message-ID: <270727.c2118391233@nixpkgs.nixlore.dev>
In-Reply-To: <270727@nixpkgs.nixlore.dev>
References: <270727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270727#issuecomment-2118391233
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for working on this!

I tried it out but disabled because activating without reboot regularly fails with `umount: /etc: target is busy.`
Maybe using `umount --lazy` would be good enough.

Also suggestions for what's user visible:
- use descriptive prefixes instead of the default `mktemp` template
- cleanup the activation script output which is quite noisy from a user perspective
  Sample output when switching between two identical generations:
  ```plain
  # /nix/var/nix/profiles/system-1409-link/activate
  remounting /etc...
  mount: /tmp/tmp.zHIII1Polh: WARNING: source write-protected, mounted read-only.
  Moving mount
  Mounting beneath top mount
  Attaching mount /tmp/tmp.DN6phFNZrA -> /etc
  Moving single attached mount
  umount: /etc: target is busy.
  Activation script snippet 'etc' failed (32)
  <<< /nix/var/nix/profiles/system-1408-link
  >>> /nix/var/nix/profiles/system-1409-link
  No version or selection state changes.
  Closure size: 2118 -> 2118 (10 paths added, 10 paths removed, delta +0, disk usage -24.5KiB).
  ```
  (the last bit is `nvd`)

EDIT: Oh and I also had the time zone issue and used the workaround mentioned above.
