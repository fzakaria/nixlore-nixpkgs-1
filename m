From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos: GNOME Settings Power Mode doesn't do anything?
Date: Mon, 23 Oct 2023 19:20:52 +0000
Message-ID: <263008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263008
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
It seems that changing the Power Mode under GNOME Settings -> Power doesn't have any effect on the system.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open GNOME Settings and go to Power.
2. Cycle through the Power Modes: Performance/Balanced/Power Saver
3. See no sysfs activity / noticeable battery life changes.

### Expected behavior
I'd expect some process to open/write some scaling_governor sysfs file while manipulating the GUI, which should be visible with either:
* `inotifywait -m -r /sys/ | grep governor`
* `watch -d grep . /sys/devices/system/cpu/cpu*/cpufreq/scaling_governor`

But nothing happens.

### Screenshots
![Screenshot from 2023-10-23 21-10-24](https://github.com/NixOS/nixpkgs/assets/133602/c546ad52-e625-49fd-9c42-77a3625219c4)

### Additional context
The cpupower CLI can change cpu scaling governor: `sudo cpupower frequency-set -g performance` (is observable in sysfs).

### Notify maintainers

### Metadata
NixOS 23.05 (898cb2064b6e98b8c5499f37e81adbdf2925f7c5).
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/263008
