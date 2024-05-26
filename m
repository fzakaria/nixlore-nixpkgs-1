From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Plasma 6.1
Date: Sun, 26 May 2024 21:55:01 +0000
Message-ID: <314371.c2132407679@nixpkgs.nixlore.dev>
In-Reply-To: <314371@nixpkgs.nixlore.dev>
References: <314371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314371#issuecomment-2132407679
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just applied this update to my machine and this was the first time that I was brought back to SDDM.

I think the main problem is, that the wayland target is being stopped.

```
systemd[1875]: Stopped target plasma-workspace-wayland.target.
```
and then also plasma workspace got stopped:

```
systemd[1875]: Stopped KDE Plasma Workspace.
systemd[1875]: plasma-plasmashell.service: Consumed 1min 15.601s CPU time, 370.9M memory peak, 0B memory swap peak.
systemd[1875]: Stopping KDE Session Management Server...
systemd[1]: Starting Network Manager Script Dispatcher Service...
systemd[1]: Started Network Manager Script Dispatcher Service.
systemd[1875]: Stopped KDE Session Management Server.
systemd[1875]: Stopping KDE Window Manager...
pipewire[2087]: mod.x11-bell: X11 I/O error handler called on display :0
pipewire[2087]: mod.x11-bell: X11 display (:0) has encountered a fatal I/O error
kwin_wayland[2008]: QtDBus: cannot relay signals from parent QObject(0x12cc930 "") unless they are emitted in the object's thread QThread(0x118cb68 "libinput-connec
QThread(0x1054a80 "").
kwalletmanager5[2222]: The Wayland connection broke. Did the Wayland compositor die?
kwalletmanager5[2222]: qt.qpa.wayland: Attempting wayland reconnect
kwalletd6[1915]: The Wayland connection broke. Did the Wayland compositor die?
kwalletd6[1915]: qt.qpa.wayland: Attempting wayland reconnect
kwalletd6[1915]: Failed to write to the pipe: Bad file descriptor.
kwalletd6[1915]: qt.qpa.wayland: Creating a fake screen in order for Qt not to crash
kwalletmanager5[2222]: Failed to write to the pipe: Bad file descriptor.
kwalletmanager5[2222]: qt.qpa.wayland: Creating a fake screen in order for Qt not to crash
electron[148333]: Lost connection to Wayland compositor.
.dino-wrapped[454251]: Lost connection to Wayland compositor.
python3.11[75432]: The Wayland connection broke. Did the Wayland compositor die?
python3.11[75432]: qt.qpa.wayland: Attempting wayland reconnect
python3.11[75432]: Failed to write to the pipe: Bad file descriptor.
python3.11[75432]: qt.qpa.wayland: Creating a fake screen in order for Qt not to crash
systemd[1875]: app-kwalletmanager5-c73ec61138c0497b8e4d4e66abfc3fc8.scope: Consumed 1.488s CPU time, 36.1M memory peak, 0B memory swap peak.
systemd[1875]: Stopped KDE Window Manager.
systemd[1875]: plasma-kwin_wayland.service: Consumed 12min 57.384s CPU time, 411.6M memory peak, 0B memory swap peak.
plasmashell[2854]: ExceptionHandler::GenerateDump cloned child 492030
plasmashell[2854]: ExceptionHandler::SendContinueSignalToChild sent continue signal to child
plasmashell[492030]: ExceptionHandler::WaitForContinueSignal waiting for continue signal...
sddm-helper[1867]: [PAM] Closing session
sddm-helper[1867]: pam_unix(sddm:session): session closed for user sandro
systemd[1875]: app-im.dino.Dino-f9ebe5bc6dde4b47a34dd970f63958e8.scope: Consumed 14.503s CPU time, 246.5M memory peak, 0B memory swap peak.
sddm-helper[1867]: pam_kwallet5(sddm:session): pam_kwallet5: pam_sm_close_session
sddm-helper[1867]: pam_kwallet5(sddm:setcred): pam_kwallet5: pam_sm_setcred
sddm-helper[1867]: [PAM] Ended.
systemd[1]: session-2.scope: Deactivated successfully.
sddm[1663]: Auth: sddm-helper exited successfully
sddm[1663]: Socket server stopping...
sddm[1663]: Socket server stopped.
sddm[1663]: Removing display SDDM::Display(0xe34c90) ...

```
