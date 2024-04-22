From: "tymscar" <tymscar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Sunshine won't work with Cuda
Date: Mon, 22 Apr 2024 03:48:45 +0000
Message-ID: <305891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305891
X-GitHub-Login: tymscar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Most of the sunshine versions posted on nixpkgs do not work with CUDA enabled.
I have tried manually to pin sunshine to each of the last 20 commits and only around 5 managed to detect my display/encoder at startup.
The nixpkgs revision that works with my machine is `56aeedf456e676d46af2595c3f66de9cf95f2cdd`.
That is sunshine `v21.0`

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install sunshine directly, or using the new service, with `pkgs.sunshine.override { cudaSupport = true; };`
2. Run sunshine
3. Try to connect or go to the homepage where you will see the errors at the top of the page

### Expected behavior
I would expect every version to work like the one from revision `56aeedf456e676d46af2595c3f66de9cf95f2cdd` where it would detect my gpu, my screen and codecs.

### Additional context
The errors I am getting on the homepage are:
```plaintext
Attention! Sunshine detected these errors during startup. We STRONGLY RECOMMEND fixing them before streaming.
- Fatal: Unable to find display or encoder during startup.
- Fatal: Please ensure your manually chosen GPU and monitor are connected and powered on.
```

Here are the full logs:
```plaintext
[2024:04:22:04:35:40]: Info: Sunshine version: 0.22.2
[2024:04:22:04:35:40]: Error: Couldn't initialize cuda: CUDA_ERROR_SYSTEM_DRIVER_MISMATCH:system has unsupported display driver / cuda driver combination
[2024:04:22:04:35:40]: Info: /dev/dri/card0 -> simpledrm
[2024:04:22:04:35:40]: Warning: No render device name for: /dev/dri/card0
[2024:04:22:04:35:40]: Info: /dev/dri/card1 -> nvidia-drm
[2024:04:22:04:35:40]: Info: System tray created
[2024:04:22:04:35:40]: Error: Environment variable WAYLAND_DISPLAY has not been defined
[2024:04:22:04:35:40]: Info: Detecting monitors
[2024:04:22:04:35:40]: Info: Detected monitor 0: HDMI-0, connected: true
[2024:04:22:04:35:40]: Info: Detected monitor 1: DP-0, connected: true
[2024:04:22:04:35:40]: Info: Detected monitor 2: DP-1, connected: false
[2024:04:22:04:35:40]: Info: Detected monitor 3: DP-2, connected: false
[2024:04:22:04:35:40]: Info: Detected monitor 4: DP-3, connected: true
[2024:04:22:04:35:40]: Info: Detected monitor 5: DP-4, connected: false
[2024:04:22:04:35:40]: Info: Detected monitor 6: DP-5, connected: false
[2024:04:22:04:35:40]: Info: Trying encoder [nvenc]
[2024:04:22:04:35:40]: Info: Screencasting with KMS
[2024:04:22:04:35:40]: Info: /dev/dri/card0 -> simpledrm
[2024:04:22:04:35:40]: Warning: No render device name for: /dev/dri/card0
[2024:04:22:04:35:40]: Info: /dev/dri/card1 -> nvidia-drm
[2024:04:22:04:35:40]: Error: Couldn't find monitor [1]
[2024:04:22:04:35:40]: Info: /dev/dri/card0 -> simpledrm
[2024:04:22:04:35:40]: Warning: No render device name for: /dev/dri/card0
[2024:04:22:04:35:40]: Info: /dev/dri/card1 -> nvidia-drm
[2024:04:22:04:35:40]: Error: Couldn't find monitor [1]
[2024:04:22:04:35:40]: Info: Screencasting with KMS
[2024:04:22:04:35:40]: Info: /dev/dri/card0 -> simpledrm
[2024:04:22:04:35:40]: Warning: No render device name for: /dev/dri/card0
[2024:04:22:04:35:40]: Info: /dev/dri/card1 -> nvidia-drm
[2024:04:22:04:35:40]: Error: Couldn't find monitor [1]
[2024:04:22:04:35:40]: Info: /dev/dri/card0 -> simpledrm
[2024:04:22:04:35:40]: Warning: No render device name for: /dev/dri/card0
[2024:04:22:04:35:40]: Info: /dev/dri/card1 -> nvidia-drm
[2024:04:22:04:35:40]: Error: Couldn't find monitor [1]
[2024:04:22:04:35:41]: Info: Encoder [nvenc] failed
[2024:04:22:04:35:41]: Error: Couldn't find any working encoder matching [nvenc]
[2024:04:22:04:35:41]: Info: // Testing for available encoders, this may generate errors. You can safely ignore those errors. //
[2024:04:22:04:35:41]: Info: Trying encoder [vaapi]
[2024:04:22:04:35:41]: Info: Screencasting with KMS
[2024:04:22:04:35:41]: Info: /dev/dri/card0 -> simpledrm
[2024:04:22:04:35:41]: Warning: No render device name for: /dev/dri/card0
[2024:04:22:04:35:41]: Info: /dev/dri/card1 -> nvidia-drm
[2024:04:22:04:35:41]: Error: Couldn't find monitor [1]
[2024:04:22:04:35:41]: Info: /dev/dri/card0 -> simpledrm
[2024:04:22:04:35:41]: Warning: No render device name for: /dev/dri/card0
[2024:04:22:04:35:41]: Info: /dev/dri/card1 -> nvidia-drm
[2024:04:22:04:35:41]: Error: Couldn't find monitor [1]
[2024:04:22:04:35:41]: Info: Screencasting with KMS
[2024:04:22:04:35:41]: Info: /dev/dri/card0 -> simpledrm
[2024:04:22:04:35:41]: Warning: No render device name for: /dev/dri/card0
[2024:04:22:04:35:41]: Info: /dev/dri/card1 -> nvidia-drm
[2024:04:22:04:35:41]: Error: Couldn't find monitor [1]
[2024:04:22:04:35:41]: Info: /dev/dri/card0 -> simpledrm
[2024:04:22:04:35:41]: Warning: No render device name for: /dev/dri/card0
[2024:04:22:04:35:41]: Info: /dev/dri/card1 -> nvidia-drm
[2024:04:22:04:35:41]: Error: Couldn't find monitor [1]
[2024:04:22:04:35:41]: Info: Encoder [vaapi] failed
[2024:04:22:04:35:41]: Info: Trying encoder [software]
[2024:04:22:04:35:41]: Info: Screencasting with KMS
[2024:04:22:04:35:41]: Info: /dev/dri/card0 -> simpledrm
[2024:04:22:04:35:41]: Warning: No render device name for: /dev/dri/card0
[2024:04:22:04:35:41]: Info: /dev/dri/card1 -> nvidia-drm
[2024:04:22:04:35:41]: Error: Couldn't find monitor [1]
[2024:04:22:04:35:41]: Info: Screencasting with KMS
[2024:04:22:04:35:41]: Info: /dev/dri/card0 -> simpledrm
[2024:04:22:04:35:41]: Warning: No render device name for: /dev/dri/card0
[2024:04:22:04:35:41]: Info: /dev/dri/card1 -> nvidia-drm
[2024:04:22:04:35:41]: Error: Couldn't find monitor [1]
[2024:04:22:04:35:41]: Info: Encoder [software] failed
[2024:04:22:04:35:41]: Fatal: Unable to find display or encoder during startup.
[2024:04:22:04:35:41]: Fatal: Please ensure your manually chosen GPU and monitor are connected and powered on.
[2024:04:22:04:35:41]: Error: Video failed to find working encoder
[2024:04:22:04:35:41]: Info: Adding avahi service Sunshine
[2024:04:22:04:35:41]: Info: Configuration UI available at [https://localhost:47990]
[2024:04:22:04:35:42]: Info: Avahi service Sunshine successfully established.
```

### Notify maintainers

@devusb

### Metadata

```console
λ ~/ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.6, NixOS, 24.05 (Uakari), 24.05.20240421.f2d7a28`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/9hisakick7wdjhafbwmiz6bbhqybkajy-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/305891
