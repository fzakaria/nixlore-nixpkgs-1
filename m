From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam no longer starts due to dconf profile
Date: Wed, 08 Jan 2025 20:09:29 +0000
Message-ID: <372216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372216
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Log (only bits I replaced were TIME, USER). `coredumpctl` debug wasn't particularly fruitful, but I'm no C programmer.
```
steam.sh[16173]: Running Steam on nixos 25.05 64-bit
steam.sh[16173]: STEAM_RUNTIME is enabled automatically
setup.sh[16222]: Steam runtime environment up-to-date!
steam.sh[16173]: Steam client's requirements are satisfied
CProcessEnvironmentManager is ready, 6 preallocated environment variables.
[TIME] Startup - updater built Dec  2 2024 21:26:10
[TIME] Startup - Steam Client launched with: '/home/USER/.local/share/Steam/ubuntu12_32/steam' '-srt-logger-opened'
01/08 15:07:36 minidumps folder is set to /tmp/dumps
01/08 15:07:36 Init: Installing breakpad exception handler for appid(steam)/version(1733265492)/tid(16284)
[TIME] Loading cached metrics from disk (/home/USER/.local/share/Steam/package/steam_client_metrics.bin)
[TIME] Using the following download hosts for Public, Realm steamglobal
[TIME] 1. https://client-update.fastly.steamstatic.com, /, Realm 'steamglobal', weight was 900, source = 'update_hosts_cached.vdf'
[TIME] 2. https://client-update.akamai.steamstatic.com, /, Realm 'steamglobal', weight was 100, source = 'update_hosts_cached.vdf'
[TIME] 3. https://client-update.steamstatic.com, /, Realm 'steamglobal', weight was 1, source = 'baked in'
[TIME] Verifying installation...
[TIME] Verification complete
UpdateUI: skip show logo
Steam logging initialized: directory: /home/USER/.local/share/Steam/logs


** (process:16284): ERROR **: TIME: Unable to open '/etc/dconf/db/nix/store/h2ry75cvpm3alp485lcis72j58vrw8wb-dconf-db', specified in dconf profile

/home/USER/.local/share/Steam/steam.sh: line 906: 16284 Trace/breakpoint trap   (core dumped) "$STEAMROOT/$STEAMEXEPATH" "$@"
```
## Steps To Reproduce

1. Run `steam`.

## Expected behavior

## Screenshots

## Additional context

Works on 6df24922a1400241dae323af55f30e4318a6ca65
Broken on 8f3e1f807051e32d8c95cd12b9b421623850a34d

I can even switch back to the system based on the older commit and steam starts up again.

## Metadata

## Notify maintainers

@NixOS/steam

@Atemu @K900 @mkg20001

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/372216
