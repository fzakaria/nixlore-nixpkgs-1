From: "nipsy" <nipsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: virtualisation.virtualbox.guest.clipboard seems to be broken with VirtualBox 7.1 (at least under X11)
Date: Thu, 26 Dec 2024 19:16:01 +0000
Message-ID: <368394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368394
X-GitHub-Login: nipsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

After upgrading my VirtualBox host under Windows to 7.1.4 and also updating the guest add-ons to the same version in my VM running NixOS, the copy/paste clipboard functionality has broken both directions.  The shared folder is still working (the only other host/guest pass through feature I'm using currently).

I'm not sure if the bug is NixOS specific right now.  VirtualBox 7.1 introduced clipboard support for Wayland also which might be part of the problem here.  I'm seeing some interesting errors below which may or may not be related to all of this having broken.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Run NixOS VM under VirtualBox 7.1.4 (Windows host) with bidirectional clipboard support enabled in the guest.
2. Run with the default enabled guest clipboard option in NixOS (`virtualisation.virtualbox.guest.clipboard`)
3. Try to copy/paste anything either direction.

## Expected behavior

Copy/paste should work both directions.

## Additional context

I was trying to find a good indicator that things are working at all.  I see the guest services running under the guest instance of NixOS:

```
# systemctl status virtualbox.service
● virtualbox.service - VirtualBox Guest Services
     Loaded: loaded (/etc/systemd/system/virtualbox.service; enabled; preset: ignored)
     Active: active (running) since Thu 2024-12-26 10:35:12 PST; 31min ago
 Invocation: 4a3642cf0a484f3e998aaedf44e9380b
   Main PID: 1056 (VBoxService)
         IP: 0B in, 0B out
         IO: 1.2M read, 0B written
      Tasks: 15 (limit: 14326)
     Memory: 2.6M (peak: 3.1M)
        CPU: 1.079s
     CGroup: /system.slice/virtualbox.service
             ├─1056 VBoxService --foreground
             └─1093 /run/current-system/sw/bin/VBoxDRMClient

Dec 26 10:35:12 richese VBoxService[1093]: 18:35:12.108087 main     OS Version: #1-NixOS SMP PREEMPT_DYNAMIC Sat Dec 14 19:04:17 UTC 2024
Dec 26 10:35:12 richese VBoxService[1093]: 18:35:12.108091 main     Executable: /nix/store/fp2gm0fs9l0kk0mkkvxg6mf77api6p4k-VirtualBox-GuestAdditions-7.1.4-6.12.5/bin/VBoxDRMClient
Dec 26 10:35:12 richese VBoxService[1093]: 18:35:12.108091 main     Process ID: 1093
Dec 26 10:35:12 richese VBoxService[1093]: 18:35:12.108091 main     Package type: LINUX_64BITS_GENERIC (OSE)
Dec 26 10:35:12 richese VBoxService[1093]: 18:35:12.108774 main     VBoxDRMClient: found compatible device: /dev/dri/renderD128
Dec 26 10:35:12 richese VBoxService[1093]: 18:35:12.109137 main     VBoxDRMClient: starting deferred resize events delivery
Dec 26 10:35:12 richese VBoxService[1093]: 18:35:12.109834 main     VBoxDRMClient: IPC server socket access granted to all users
Dec 26 10:35:14 richese VBoxService[1056]: 18:35:12.152563 automount vbsvcAutomounterMountIt: Successfully mounted 'Downloads' on '/media/sf_Downloads'
Dec 26 10:35:14 richese VBoxService[1093]: 18:35:12.365050 Timer    VBoxDRMClient: push screen layout data of 1 display(s) to DRM stack, fPartialLayout=false, rc=VINF_SUCCESS
Dec 26 10:35:19 richese VBoxService[1093]: 18:35:19.393485 IpcCLT-1806 VBoxDRMClient: IPC client connection started
```

I also see these errors when running this command.  I can't say for certain this command is particularly useful otherwise.  I just happened to stumble across it while trying to troubleshoot things and thought the missing library errors were potentially related to all of this new VirtualBox 7.1.x functionality related to now supporting both Wayland and X11:

```
% VBoxClient --clipboard
19:07:52.138341 main     VBoxClient 7.1.4_NixOS r165100 (verbosity: 0) linux.amd64 (Oct 10 2024 17:18:29) release log
19:07:52.138343 main     Log opened 2024-12-26T19:07:52.138337000Z
19:07:52.138408 main     OS Product: Linux
19:07:52.138412 main     OS Release: 6.12.5
19:07:52.138415 main     OS Version: #1-NixOS SMP PREEMPT_DYNAMIC Sat Dec 14 19:04:17 UTC 2024
19:07:52.138418 main     Executable: /nix/store/fp2gm0fs9l0kk0mkkvxg6mf77api6p4k-VirtualBox-GuestAdditions-7.1.4-6.12.5/bin/VBoxClient
19:07:52.138418 main     Process ID: 21210
19:07:52.138418 main     Package type: LINUX_64BITS_GENERIC (OSE)
19:07:52.138430 main      VBoxClient 7.1.4_NixOS r165100 started. Verbose level = 0
19:07:52.138517 main      rtldrNativeLoad: dlopen('libwayland-client.so', RTLD_NOW | RTLD_LOCAL) failed: libwayland-client.so: cannot open shared object file: No such file or directory
19:07:52.138549 main      rtldrNativeLoad: dlopen('libwayland-client.so.0', RTLD_NOW | RTLD_LOCAL) failed: libwayland-client.so.0: cannot open shared object file: No such file or directory
19:07:52.138767 main      rtldrNativeLoad: dlopen('libX11.so', RTLD_NOW | RTLD_LOCAL) failed: libX11.so: cannot open shared object file: No such file or directory
19:07:52.138911 main      rtldrNativeLoad: dlopen('libX11.so.6', RTLD_NOW | RTLD_LOCAL) failed: libX11.so.6: cannot open shared object file: No such file or directory
19:07:52.139247 main      Session type is: VBGHDISPLAYSERVERTYPE_NONE
19:07:52.139298 main      Service: Shared Clipboard
19:07:52.139743 main      Daemonizing service ...
```

## Metadata

```
# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.5, NixOS, 25.05 (Warbler), 25.05.20241219.d70bd19`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/8fwsiv0hd7nw1brkvka0jf1frk3m7qkr-source`
```

## Notify maintainers

@svanderburg @FriedrichAltheide @blitz

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368394
