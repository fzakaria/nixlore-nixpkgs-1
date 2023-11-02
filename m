From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: obs-studio: Temporal AQ not supported
Date: Thu, 02 Nov 2023 18:54:22 +0000
Message-ID: <265075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265075
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When trying to record a video, OBS crashes with this error message:
```console
[h264_nvenc @ 0x3403480] Temporal AQ not supported
[h264_nvenc @ 0x3403480] No capable devices found
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. `rm -rf ~/.config/obs-studio`
2. `nix run nixpkgs#obs-studio`
3. Pick `Optimize just for recording` on startup
4. Add a `Screen Capture (XSHM)` source
5. Press `Start Recording`

### Expected behavior
Records normally.

### Additional context
OBS studio worked fine like a month ago, so I suspect that there was a regression somewhere.
`Window Capture (Xcomposite)` source also does not display anything on the preview. Probably related.

### Notify maintainers
@jb55 @MP2E @deviant @materusPL

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.60, NixOS, 23.11 (Tapir), 23.11.20231029.0cbe9f6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - nixpkgs: `/nix/store/z6w242l49pbrdawkz5vdhfxh2mvsj36c-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/265075
