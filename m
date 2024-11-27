From: "Nikola-Milovic" <Nikola-Milovic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Obsidian, silently fails, no errors, doesn't start the program
Date: Wed, 27 Nov 2024 19:19:28 +0000
Message-ID: <359254.c2504626153@nixpkgs.nixlore.dev>
In-Reply-To: <359254@nixpkgs.nixlore.dev>
References: <359254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359254#issuecomment-2504626153
X-GitHub-Login: Nikola-Milovic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Started working after an update, not sure what fixed it.

EDIT: Seems that removing ~/.config/obsidian makes it work when running with `--disable-gpu`, but its not consistant, will keep monitoring it

```
~ ➜ obsidian --disable-gpu
2024-11-27 19:41:38 Loading main app package /nix/store/qhw0pn4c3fbd9l4f8xcqqh3a5wx7lk5c-obsidian-1.7.6/share/obsidian/obsidian.asar
Ignored: Error: ENOENT: no such file or directory, open '/home/nikola/.config/obsidian/obsidian.json'
2024-11-27 19:41:38 Checking for update using Github
2024-11-27 19:41:38 Success.
2024-11-27 19:41:38 Latest version is 1.7.7
2024-11-27 19:41:38 Downloading update from https://github.com/obsidianmd/obsidian-releases/releases/download/v1.7.7/obsidian-1.7.7.asar.gz
2024-11-27 19:41:39 Verifying hash & signature. Size= 8000009
2024-11-27 19:41:39 Saving file
2024-11-27 19:41:39 Update complete.
[662279:1127/204145.716354:ERROR:wayland_event_watcher.cc(47)] libwayland: warning: queue 0x177c00743a00 destroyed while proxies still attached:

[662279:1127/204145.716425:ERROR:wayland_event_watcher.cc(47)] libwayland:   wl_shm_pool#51 still attached
```
