From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SteamVR 2.0.x not working
Date: Wed, 01 Nov 2023 22:05:32 +0000
Message-ID: <264896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264896
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I am not sure if this is because of a change in Nixpkgs or in SteamVR, but I am not able to get SteamVR working anymore.

When launching SteamVR, I get an error (Error 405) about my graphics drivers needing to be updated.
![image](https://github.com/NixOS/nixpkgs/assets/11587657/1fc75ca8-af0c-4043-85ab-1fd2d83b8128)

The headset does not turn on (DRM device is not being leased) and the performance graph doesn't show any activity.

I can find the following error in SteamVR logs for vrcompositor:

```
WaylandHMDLeaseDevice::LeaseDevice_DrmFD: No libdrm.so
```

By replacing the launch command of SteamVR with a terminal, I was able to manually launch SteamVR (bypassing Steam Linux Runtime Sniper a.k.a. pressure-vessel based SLR) and it was working fine.

So this might be a deeper issue with libdrm not working properly with Steam Linux Runtime Sniper.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Launch SteamVR using Steam

### Expected behavior
SteamVR working

### Screenshots

### Additional context

### Notify maintainers

@mkg20001 @jagajaga @jonringer

@Atemu I have seen you in other issues regarding SteamVR, so I wanted to ask you if you could confirm this behavior.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.9-zen2, NixOS, 23.11 (Tapir), 23.11.20231029.0cbe9f6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - channels(scrumplex): `""`
 - nixpkgs: `/etc/nix/channels/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/264896
