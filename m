From: "GsakuL" <GsakuL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (`citrix-workspace`) `selfservice` requests `glib-networking`
Date: Fri, 14 Jun 2024 08:16:14 +0000
Message-ID: <319360.c2167501008@nixpkgs.nixlore.dev>
In-Reply-To: <319360@nixpkgs.nixlore.dev>
References: <319360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319360#issuecomment-2167501008
X-GitHub-Login: GsakuL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

no i did not, i used `strace -o citrix.strace.log selfservice`

So now i tried stuff, and it's even more confusing.
somehow, something causes the session(?) to bork, once Citrix shows `please install glib-networking`.

- (re)boot, ran `strace -f -o citrix.log/10 selfservice` and it worked, login ok. However citrix would exit upon closing the window and does not show a tray icon.
- reboot
- wait for/until `A stop job is running for User Manager for UID 1000 (1min 30s / 2min)` (my uid)
- reboot continued
- ran Citrix from Desktop, it stays on the load screen, doesn't even open the login popup. closing this and opening it again shows the error
- (no reboot)
- ran `strace -f -o citrix.log/11 selfservice` and still showing the error
- reboot, wait for stop job
- ran `strace -f -o citrix.log/12 selfservice --icaroot /nix/store/aqd80k5z8znfaqmgcamarfxzf7shks0p-citrix-workspace-24.2.0.65/opt/citrix-icaclient` (see desktop file) and it worked
- close citrix, terminal still locked (like above)
- reboot, wait for stop job
- `strace -o citrix.log/13 selfservice` (no `-f`), and it works
- exititing citrx "lets the terminal free"
- reboot, wait for stop job
- ran Citrix from Desktop, it again shows the error
- ran `strace -f -o citrix.log/14 selfservice` and it shows the error

due to GitHub upload limit of 25mb i chose to use an archive:

```txt
 65M 10.log
 18M 11.log
 85M 12.log
1,3M 13.log
 27M 14.log
```
[logs10-14.tar.gz](https://github.com/user-attachments/files/15834911/logs10-14.tar.gz)

```
cat /nix/store/aqd80k5z8znfaqmgcamarfxzf7shks0p-citrix-workspace-24.2.0.65/share/applications/selfservice.desktop

[Desktop Entry]
Encoding=UTF-8
Version=1.0
Type=Application
Name=Citrix Workspace
Categories=Application;Network;X-Red-Hat-Base;X-SuSE-Core-Internet;
Icon=/nix/store/aqd80k5z8znfaqmgcamarfxzf7shks0p-citrix-workspace-24.2.0.65/opt/citrix-icaclient/icons/receiver.png
TryExec=/nix/store/aqd80k5z8znfaqmgcamarfxzf7shks0p-citrix-workspace-24.2.0.65/opt/citrix-icaclient/selfservice
Exec=/nix/store/aqd80k5z8znfaqmgcamarfxzf7shks0p-citrix-workspace-24.2.0.65/opt/citrix-icaclient/selfservice --icaroot /nix/store/aqd80k5z8znfaqmgcamarfxzf7shks0p-citrix-workspace-24.2.0.65/opt/citrix-icaclient

```
