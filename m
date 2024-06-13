From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tracker-miners: not indexing music files
Date: Thu, 13 Jun 2024 15:14:45 +0000
Message-ID: <319587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319587
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
GNOME Music appears empty, but there are music files in my music folder.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Deploy NixOS with flake `gilab:yajoman/minfra/7d6b0bc5cceee0b02be1695a7faa0047f6acbfc6#nixosConfigurations.yajothink`
2. Log in.
3. Add music files in music folder.
4. Open GNOME Music.

### Expected behavior
Music shows up.

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/973709/9d6b04a3-ceea-46d7-bc66-4246f541942c)

### Additional context
```
> systemctl status --user tracker-miner-fs-3.service 
● tracker-miner-fs-3.service - Tracker file system data miner
     Loaded: loaded (/etc/systemd/user/tracker-miner-fs-3.service; linked-runtime; preset: enabled)
     Active: active (running) since Thu 2024-06-13 15:08:41 WEST; 1h 1min ago
   Main PID: 5861 (.tracker-miner-)
      Tasks: 10 (limit: 18759)
     Memory: 22.3M (peak: 95.1M swap: 5.0M swap peak: 12.0M)
        CPU: 1.749s
     CGroup: /user.slice/user-1000.slice/user@1000.service/background.slice/tracker-miner-fs-3.service
             └─5861 /nix/store/5934niqv7svsvnj3f80xgim7dw2x8bbk-tracker-miners-3.7.3/libexec/tracker-miner-fs-3

jun 13 15:08:41 yajothink .tracker-miner-[5861]: Could not launch metadata extractor: Falló al ejecutar el proceso hijo «/nix/store/5934niqv7svsvnj3f80xgim7dw2x8bbk-tracker-miners-3.7.3/libexec/tracker-extract-3» (Permission denied)
jun 13 15:08:48 yajothink .tracker-miner-[5861]: Could not launch metadata extractor: Falló al ejecutar el proceso hijo «/nix/store/5934niqv7svsvnj3f80xgim7dw2x8bbk-tracker-miners-3.7.3/libexec/tracker-extract-3» (Permission denied)
jun 13 15:58:32 yajothink .tracker-miner-[5861]: Could not launch metadata extractor: Falló al ejecutar el proceso hijo «/nix/store/5934niqv7svsvnj3f80xgim7dw2x8bbk-tracker-miners-3.7.3/libexec/tracker-extract-3» (Permission denied)
jun 13 15:58:38 yajothink .tracker-miner-[5861]: Could not launch metadata extractor: Falló al ejecutar el proceso hijo «/nix/store/5934niqv7svsvnj3f80xgim7dw2x8bbk-tracker-miners-3.7.3/libexec/tracker-extract-3» (Permission denied)
jun 13 16:02:44 yajothink .tracker-miner-[5861]: Could not launch metadata extractor: Falló al ejecutar el proceso hijo «/nix/store/5934niqv7svsvnj3f80xgim7dw2x8bbk-tracker-miners-3.7.3/libexec/tracker-extract-3» (Permission denied)
jun 13 16:02:48 yajothink .tracker-miner-[5861]: Could not launch metadata extractor: Falló al ejecutar el proceso hijo «/nix/store/5934niqv7svsvnj3f80xgim7dw2x8bbk-tracker-miners-3.7.3/libexec/tracker-extract-3» (Permission denied)
jun 13 16:09:01 yajothink .tracker-miner-[5861]: Could not launch metadata extractor: Falló al ejecutar el proceso hijo «/nix/store/5934niqv7svsvnj3f80xgim7dw2x8bbk-tracker-miners-3.7.3/libexec/tracker-extract-3» (Permission denied)
jun 13 16:09:01 yajothink .tracker-miner-[5861]: Could not launch metadata extractor: Falló al ejecutar el proceso hijo «/nix/store/5934niqv7svsvnj3f80xgim7dw2x8bbk-tracker-miners-3.7.3/libexec/tracker-extract-3» (Permission denied)
jun 13 16:09:05 yajothink .tracker-miner-[5861]: Could not launch metadata extractor: Falló al ejecutar el proceso hijo «/nix/store/5934niqv7svsvnj3f80xgim7dw2x8bbk-tracker-miners-3.7.3/libexec/tracker-extract-3» (Permission denied)
jun 13 16:09:05 yajothink .tracker-miner-[5861]: Could not launch metadata extractor: Falló al ejecutar el proceso hijo «/nix/store/5934niqv7svsvnj3f80xgim7dw2x8bbk-tracker-miners-3.7.3/libexec/tracker-extract-3» (Permission denied)
```
One new line of those appears every time I drop a music file on the music folder.

### Notify maintainers

@bobby285271 @hedning @jtojnar @dasj19

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.32, NixOS, 24.05 (Uakari), 24.05.20240609.2819fff`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/giq1qbcwfx5gq0g9jf6id0b3m55a860j-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/319587
