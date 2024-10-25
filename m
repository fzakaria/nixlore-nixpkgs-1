From: "4JX" <4JX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bluetooth not working on latest nixos-unstable commit
Date: Fri, 25 Oct 2024 21:05:48 +0000
Message-ID: <346443.c2438846641@nixpkgs.nixlore.dev>
In-Reply-To: <346443@nixpkgs.nixlore.dev>
References: <346443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346443#issuecomment-2438846641
X-GitHub-Login: 4JX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding my experience here:
```
» nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.5, NixOS, 24.11 (Vicuna), 24.11.20241023.2768c7d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - channels(root): `""`
 - nixpkgs: `/nix/store/lsy6c2f9alj2gkjj36h754kk63x6701l-source`
```
**Misc:** Intel AX2000, GNOME as the Desktop Environment, attempting to pair with a previously paired Sony WH-CH720N.

### Symptoms
I cannot connect or pair through the GNOME bluetooth settings, the screen just hangs on the spinner. Tried on `6.6`, `6.10.2` and `6.11.5`. Logs show:
```
Oct 25 21:58:15 terra .gnome-control-[8110]: Setting up /org/bluez/hci0/dev_ID failed: Timeout was reached
...
Oct 25 21:59:50 terra bluetoothd[1105]: Pair device failed: Timeout (0x08)
(trying again)
Oct 25 22:02:23 terra .gnome-control-[8110]: Setting up /org/bluez/hci0/dev_ID failed: GDBus.Error:org.bluez.Error.AuthenticationRejected: Authentication Rejected
```
After the connection attempt fails `bluetoothctl` still shows `[WH-CH720N]` as though the connection setup has been left in some limbo state. The output of `btmon` is not quite the same as bob's, no explicit auth faileds show up there.

### Workaround
Since my device was already paired, this may have allowed me to bypass some authentication steps. To connect from a disconnected and forgotten state, I used the following commands:
```
sudo bluetoothctl
power on // <--- If bluetooth is off
scan on
[bluetooth]# [NEW] Device DEVICEMAC DEVICENAME // <--- Wait for your device to appear
connect DEVICEMAC
```
For others trying to follow this, there's also `pair DEVICEMAC` to initiate pairing. Not sure how that'll go.

I noticed that sometimes with this method the headphones would be picked up as generic bluetooth audio devices. Turning them off and on again to let them advertise themselves fixes it. Putting them in pairing mode is not needed.

After doing this once I'm also able to use the GNOME UI to connect to them and it survives a reboot.

Will eventually play around with the `bluez` version patching, but this at least temporarily solves my issue.
