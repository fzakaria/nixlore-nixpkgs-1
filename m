From: "VeilSilence" <VeilSilence@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gpu-screen-recorder-ui: init at 1.12.2
Date: Sun, 17 Aug 2025 12:03:45 +0000
Message-ID: <369574.c3194340770@nixpkgs.nixlore.dev>
In-Reply-To: <369574@nixpkgs.nixlore.dev>
References: <369574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369574#issuecomment-3194340770
X-GitHub-Login: VeilSilence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```shell
● gpu-screen-recorder-ui.service - GPU Screen Recorder UI Service
     Loaded: loaded (/etc/systemd/user/gpu-screen-recorder-ui.service; enabled; preset: ignored)
    Drop-In: /nix/store/szj3sx9y7r5xfbgbyy15yancrpaylb4a-user-units/gpu-screen-recorder-ui.service.d
             └─overrides.conf
     Active: active (running) since Sun 2025-08-17 14:50:50 +03; 48s ago
 Invocation: 192eddeb8f80466aaf8fd3093862b61a
   Main PID: 2883 (.gsr-ui-wrapped)
      Tasks: 3 (limit: 76913)
     Memory: 17.5M (peak: 52.4M)
        CPU: 585ms
     CGroup: /user.slice/user-1000.slice/user@1000.service/app.slice/gpu-screen-recorder-ui.service
             ├─2883 /nix/store/knnqxpy6rbakrhhdbg496fv1hpzjhhy3-gpu-screen-recorder-ui-1.6.1/bin/gsr-ui launch-daemon
             └─2905 /nix/store/knnqxpy6rbakrhhdbg496fv1hpzjhhy3-gpu-screen-recorder-ui-1.6.1/bin/gsr-global-hotkeys --all
Aug 17 14:50:50 Nix impurity[2896]: PID 2890 executed /bin/sh
Aug 17 14:50:50 Nix gsr-ui[2894]: /bin/sh: line 1: sh: command not found
Aug 17 14:50:50 Nix gsr-ui[2890]: gsr error: gsr_dbus_call_screencast_method: failed with error: Portal operation not allowed: Unable to open /proc/2890/root
Aug 17 14:50:50 Nix gsr-ui[2890]: gsr error: gsr_dbus_screencast_create_session: failed to setup ScreenCast session. Make sure you have a desktop portal running >
Aug 17 14:50:50 Nix gsr-ui[2883]: Warning: Wayland doesn't support this program properly and XWayland is required. Things may not work as expected. Use X11 if yo>
Aug 17 14:50:50 Nix gsr-ui[2883]: gsr-ui info: running command: gpu-screen-recorder --list-capture-options /dev/dri/card1 nvidia
Aug 17 14:50:50 Nix gsr-ui[2903]: gsr error: gsr_dbus_call_screencast_method: failed with error: Portal operation not allowed: Unable to open /proc/2903/root
Aug 17 14:50:50 Nix gsr-ui[2903]: gsr error: gsr_dbus_screencast_create_session: failed to setup ScreenCast session. Make sure you have a desktop portal running >
Aug 17 14:50:50 Nix gsr-ui[2883]: Info: gsr ui is now ready, waiting for inputs. Press alt+z to show/hide the overlay
Aug 17 14:50:50 Nix gsr-ui[2883]: Warning: Failed to read config file: /home/veilfear/.config/gpu-screen-recorder/config_ui
~
```
I'm using KDE, and the service fails to use portal. 
Also need patch shebang for `sh` looks like.
