From: "M1N0RM1N3R" <M1N0RM1N3R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: osu-lazer-bin-2024.521.2 fails to launch; "No usable renderer was found!" error in logs
Date: Mon, 27 May 2024 15:58:21 +0000
Message-ID: <315127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315127
X-GitHub-Login: M1N0RM1N3R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When installing the package to the `~/.nix-profile` on Pop!_OS 22.04, attempting to launch it does nothing.
Attempting to run `osu!` (the value of the `Exec` key in the generated .desktop entry) in a Bash shell also does nothing before exiting after a second or two. Doing [`echo $?`](https://stackoverflow.com/a/36837229) reveals that it returned an exit status of 0. Huh.
I later went to look for any logs the game may have generated. I found new runtime, network, and auth logs, and I've attached a copy of those here:

[1716813722.auth.log](https://github.com/NixOS/nixpkgs/files/15455980/1716813722.auth.log)
[1716813722.network.log](https://github.com/NixOS/nixpkgs/files/15455981/1716813722.network.log)
[1716813722.runtime.log](https://github.com/NixOS/nixpkgs/files/15455982/1716813722.runtime.log)

The `runtime.log` file is probably the most informative...

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install the `osu-lazer-bin` package to the `~/.nix-profile` (I'm using home-manager)
2. Add `$HOME/.nix-profile/share` to `XDG_DATA_DIRS` in your `~/.profile` script (I have it declared in `home.sessionVariables` in my `home.nix`, and I put `source $HOME/.nix-profile/etc/profile.d/hm-session-vars.sh` at the end of my `~/.profile`), then log out and log back in.
3. Try to launch osu!, via the launcher or the terminal. No window will open.
4. Check in `~/.local/share/osu/logs` for any log files named `${timestamp}.${type}.log`. They'll probably look somewhat like what I attached.

### Expected behavior
The game should launch correctly when I type `Win` `o` `s` `u` `Enter`, for one...

### Screenshots
How about 60 of them every second? (OBS installed via home-manager too :wink:)

https://github.com/NixOS/nixpkgs/assets/74984624/befb3002-8628-436d-9a97-4171f2ed4195

### Additional context
The package seemed to work fine with home-manager on NixOS (using KDE Plasma), but not Pop!_OS. (which is based on Ubuntu)

### Notify maintainers

@delan @gepbird @spacefault @stepbrobd

### Metadata
```console
ps@ps-aorus:~$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/y11cs26gb9b1irv5hk776mra7hgy80bl-nix-info
copying path '/nix/store/y11cs26gb9b1irv5hk776mra7hgy80bl-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0-76060800daily20240311-generic, Pop!_OS, 22.04 LTS, nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.21.2`
 - nixpkgs: `/nix/store/62ca8xfz3n92p57sdds15r4s07kyls6i-source`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/315127
