From: "presto8" <presto8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mDNS .local addresses are not resolved by system (nsswitch)
Date: Wed, 17 Jan 2024 02:46:33 +0000
Message-ID: <281445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281445
X-GitHub-Login: presto8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
On 23.11, resolving mDNS .local addresses does not work any more.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable services.avahi.nssmdns = true
2. Try and ping otherhost.local on the network
3. Ping does not work.
4. Run avahi-resolve -n otherhost.local
5. avahi-resolve returns IP address of otherhost.local

### Expected behavior
In 23.05, this worked as expected. In 23.11, the Avahi package may have been updated. In nsswitch.conf, if the "hosts: " line has "mdns_minimal", resolving .local does not work. If "hosts:" has "mdns4_minimal", then resolving does work. I think this may be because the underlying Avahi package was updated?

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
- system: `"x86_64-linux"`
 - host os: `Linux 6.1.69, NixOS, 23.11 (Tapir), 23.11.20231225.d02d818`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/281445
