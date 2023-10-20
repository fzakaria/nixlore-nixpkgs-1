From: "jptrzy" <jptrzy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Heroic Launcher gog's games won't install
Date: Fri, 20 Oct 2023 13:21:34 +0000
Message-ID: <262299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262299
X-GitHub-Login: jptrzy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Heroic Launcher while trying to install a game from gog will download it, but won't install it.

You can see downloaded installer inside your `${HOME}/.cache/heroicGOGdl` directory.

After "installation", launcher will say on the game's details screen that `Game not available`

### Expected behavior
It should install.

### Screenshots
![1697807298_427143108](https://github.com/NixOS/nixpkgs/assets/41678464/56e04ab5-5950-464f-9aea-9cf85864863e)

### Additional context
You can't just use the gog installer like in a normal linux distribution:
```console
[user@system:~]$ sh .cache/heroicGOGdl/dead_cells_1_24_4_65630.s
Verifying archive integrity... All good.
Uncompressing Dead Cells (GOG.com)  100%
Collecting info for this system...
Operating system: linux
CPU Arch: x86_64
trying mojosetup in bin/linux/x86_64
USING en_US
./startmojo.sh: 55: /tmp/selfgz4843828657/bin/linux/x86_64/mojosetup: not found
Error: Couldn't run mojosetup
.cache/heroicGOGdl/dead_cells_1_24_4_65630.s: line 517: /bin/rm: No such file or directory
```
So you need to use **steam-run** to install it.

### Notify maintainers
@aidalgol

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.58, NixOS, 23.05 (Stoat), 23.05.20231018.80c1aab`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
**heroic-launcher**: 2.9.2 - unstable nixpkgs

---
GitHub: https://github.com/NixOS/nixpkgs/issues/262299
