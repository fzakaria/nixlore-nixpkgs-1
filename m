From: "dweee" <dweee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/kmscon: prevents entering the desktop environment
Date: Sun, 02 Mar 2025 10:57:39 +0000
Message-ID: <385497.c2692674860@nixpkgs.nixlore.dev>
In-Reply-To: <385497@nixpkgs.nixlore.dev>
References: <385497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385497#issuecomment-2692674860
X-GitHub-Login: dweee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Spent a lot of time trying to figure this issue out, just going to disable kmscon for now and keep a specialisation around to test it later if any updates/patches come along. Please ping me if there is anything I can test or any logs that could help find the actual fault. Only thing worth noting I figure out is that this does not seem to be display manager related as both sddm and gdm had this issue.

sddm display-manager.service log dump:
```
systemd: Started Display Manager.
░░ Subject: A start job for unit display-manager.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit display-manager.service has finished successfully.
░░ 
░░ The job identifier is 407.
sddm: Initializing...
sddm: Starting...
sddm: Logind interface found
sddm: Adding new display...
sddm: Loaded empty theme configuration
sddm: Using VT 7
sddm: Display server started.
sddm: Socket server starting...
sddm: Socket server started.
sddm: Loading theme configuration from "/run/current-system/sw/share/sddm/themes/[SNIP]/theme.conf"
sddm: Greeter starting...
sddm-helper: Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
sddm-helper: [PAM] Starting...
sddm-helper: [PAM] Authenticating...
sddm-helper: [PAM] returning.
sddm: Greeter session started successfully
sddm: Auth: sddm-helper exited successfully
sddm: Greeter stopped. SDDM::Auth::HELPER_SUCCESS
systemd: Stopping Display Manager...
sddm: Signal received: SIGTERM
sddm: Socket server stopping...
sddm: Socket server stopped.
systemd: display-manager.service: Deactivated successfully.
systemd: Stopped Display Manager.
```

gdm display-manager.service log dump:
```
systemd: Starting Display Manager...
systemd: Started Display Manager.
gdm: Gdm: GdmDisplay: Session never registered, failing
gdm: Gdm: Child process -2529 was already dead.
gdm: Gdm: GdmDisplay: Session never registered, failing
gdm: Gdm: Child process -2529 was already dead.
gdm: Gdm: GdmDisplay: Session never registered, failing
gdm: Gdm: Child process -2584 was already dead.
gdm: Gdm: GdmDisplay: Session never registered, failing
gdm: Gdm: Child process -2584 was already dead.
gdm: Gdm: GdmDisplay: Session never registered, failing
gdm: Gdm: Child process -2601 was already dead.
gdm: Gdm: GdmDisplay: Session never registered, failing
gdm: Gdm: Child process -2601 was already dead.
gdm: Gdm: GdmDisplay: Session never registered, failing
gdm: Gdm: Child process -2618 was already dead.
gdm: Gdm: GdmDisplay: Session never registered, failing
gdm: Gdm: Child process -2618 was already dead.
gdm: Gdm: GdmDisplay: Session never registered, failing
gdm: Gdm: Child process -2635 was already dead.
gdm: Gdm: GdmDisplay: Session never registered, failing
gdm: Gdm: Child process -2635 was already dead.
gdm: Gdm: GdmDisplay: Session never registered, failing
gdm: Gdm: GdmLocalDisplayFactory: maximum number of X display failures reached: check X server log for errors
gdm: Gdm: Child process -2652 was already dead.
systemd: Stopping Display Manager...
systemd: display-manager.service: Deactivated successfully.
systemd: Stopped Display Manager.
```
