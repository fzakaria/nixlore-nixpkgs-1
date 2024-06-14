From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos: alsa-store.service crashes because `/var/lib/alsa/asound.state` does not exist
Date: Fri, 14 Jun 2024 12:19:51 +0000
Message-ID: <319809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319809
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

On my new laptop with a brand new installation, I run into this service failing to start:
```
Jun 14 12:37:40 LYKOURGOS systemd[1]: Starting Store Sound Card State...
Jun 14 12:37:40 LYKOURGOS alsactl[73843]: /nix/store/xqxc5fivgzbwqwg6nyw96imanvkv36nh-alsa-utils-1.2.10/sbin/alsactl: load_state:1689: Cannot open /var/lib/alsa/asound.state for reading: No such file or directory
Jun 14 12:37:40 LYKOURGOS alsactl[73843]: Found hardware: "HDA-Intel" "ATI R6xx HDMI" "HDA:1002aa01,00aa0100,00100800" "0xf111" "0x0005"
Jun 14 12:37:40 LYKOURGOS alsactl[73843]: Hardware is initialized using a generic method
Jun 14 12:37:40 LYKOURGOS alsactl[73843]: Found hardware: "HDA-Intel" "Realtek ALC295" "HDA:10ec0295,f1110005,00100002" "0xf111" "0x0005"
Jun 14 12:37:40 LYKOURGOS alsactl[73843]: Hardware is initialized using a generic method
Jun 14 12:37:40 LYKOURGOS systemd[1]: alsa-store.service: Main process exited, code=exited, status=99/n/a
Jun 14 12:37:40 LYKOURGOS systemd[1]: alsa-store.service: Failed with result 'exit-code'.
Jun 14 12:37:40 LYKOURGOS systemd[1]: Failed to start Store Sound Card State.
```
On my desktop (whose installation dates back to 20.09), this file exists.

### Steps To Reproduce
Steps to reproduce the behavior:

Unknown. I appear to be first person to run into this bug. I merely installed NixOS with sound enabled via pipewire and this is what I get.

My config is relatively vanilla NixOS; no external projects. Key points I think are relevant are that I use pipewire with alsa compat and that I installed very recently using 7d916e720af6b2ca355e4d0cfb8e4f742c172239.

### Expected behavior
A clear and concise description of what you expected to happen.

It should not fail to start.

Should the file exist though? What is supposed to create it?

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

Is this service even relevant with pipewire?

### Notify maintainers

@Kranzes @K900 (pipewire maintainers)

@edolstra (added alsa-store.service)

@comfysage (authored 4b0fd3799011f074c15531bba6027b04133e4e10 which seems related)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/319809
