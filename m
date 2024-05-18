From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM Greeter crashes in some combination used with kwin
Date: Sat, 18 May 2024 21:39:38 +0000
Message-ID: <311450.c2119009841@nixpkgs.nixlore.dev>
In-Reply-To: <311450@nixpkgs.nixlore.dev>
References: <311450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311450#issuecomment-2119009841
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No idea, works on Intel iGPU.

> ```
> Mai 13 21:06:33 Yon sddm-helper[1550]: [PAM] Starting...
> Mai 13 21:06:33 Yon sddm-helper[1550]: [PAM] Authenticating...
> Mai 13 21:06:33 Yon sddm-helper[1550]: [PAM] returning.
> Mai 13 21:06:33 Yon sddm[1545]: Greeter session started successfully
> Mai 13 21:06:35 Yon sddm[1545]: Message received from greeter: Connect
> Mai 13 21:06:56 Yon sddm[1545]: Error from greeter session: "Process crashed"
> Mai 13 21:06:56 Yon sddm[1545]: Auth: sddm-helper (--socket /tmp/sddm-auth-28334843-3453-40d7-b871-f96a6180049c --id 2 --start /nix/store/4vr0hbjmbnmr8k5gv4mdwfvc36csr6pr-sddm-wrapped/bin/sddm-greeter-qt6 --socket /tmp/sddm--UJfsPi --theme /run/current-system/sw/share/sddm/themes/breeze --user sddm --display-server /nix/store/rizf7g8a5w26lxamz1f5d41knd01pivk-kwin-6.0.4.1/bin/kwin_wayland --no-global-shortcuts --no-kactivities --no-lockscreen --locale1 --greeter) crashed (exit code 1)
> Mai 13 21:06:56 Yon sddm[1545]: Error from greeter session: "Process crashed"
> Mai 13 21:06:56 Yon sddm[1545]: Auth: sddm-helper exited with 1
> Mai 13 21:06:56 Yon sddm[1545]: Greeter stopped. SDDM::Auth::HELPER_AUTH_ERROR
> ```

Why is sddm-helper crashing here? We need some log of that.

This should look like

```
Mai 17 22:48:03 magnesium sddm[1688]: Greeter starting...
Mai 17 22:48:03 magnesium sddm-helper[1718]: Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
                                             Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
                                             If this causes problems, reconfigure your locale. See the locale(1) manual
                                             for more information.
Mai 17 22:48:03 magnesium sddm-helper[1718]: [PAM] Starting...
Mai 17 22:48:03 magnesium sddm-helper[1718]: [PAM] Authenticating...
Mai 17 22:48:03 magnesium sddm-helper[1718]: [PAM] returning.
Mai 17 22:48:04 magnesium sddm[1688]: Greeter session started successfully
Mai 17 22:48:09 magnesium sddm[1688]: Message received from greeter: Connect
Mai 17 22:48:19 magnesium sddm[1688]: Message received from greeter: Login
Mai 17 22:48:19 magnesium sddm[1688]: Reading from "/nix/store/v23ycy8rx18cfbszmd25jn5fcw8yz2wz-desktops/share/wayland-sessions/plasma.desktop"
Mai 17 22:48:19 magnesium sddm[1688]: Session "/nix/store/v23ycy8rx18cfbszmd25jn5fcw8yz2wz-desktops/share/wayland-sessions/plasma.desktop" selected, command: "/nix/store/j0a472qirvpiarg9kwsvqxch2m906i1n-plasma-workspace-6.0.4/libexec/plasma-dbus-run-session-if-needed /nix/store/j0a472qirvpiarg9kwsvqxch2m906i1n-plasma-workspace-6.0.4/bin/startplasma-wayland" for VT 2
Mai 17 22:48:19 magnesium sddm-helper[1898]: Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
                                             Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
                                             If this causes problems, reconfigure your locale. See the locale(1) manual
                                             for more information.
Mai 17 22:48:19 magnesium sddm-helper[1898]: [PAM] Starting...
Mai 17 22:48:19 magnesium sddm-helper[1898]: [PAM] Authenticating...
Mai 17 22:48:19 magnesium sddm-helper[1898]: [PAM] Preparing to converse...
Mai 17 22:48:19 magnesium sddm-helper[1898]: [PAM] Conversation with 1 messages
Mai 17 22:48:19 magnesium sddm-helper[1898]: pam_kwallet5(sddm:auth): pam_kwallet5: pam_sm_authenticate
Mai 17 22:48:19 magnesium sddm-helper[1898]: [PAM] returning.
```
