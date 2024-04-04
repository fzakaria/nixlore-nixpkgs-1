From: "boustanihani" <boustanihani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Issue / Bug: Weird behaviur using systemd user services
Date: Thu, 04 Apr 2024 09:15:09 +0000
Message-ID: <301488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301488
X-GitHub-Login: boustanihani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to report a bug due to a weird behaviour using `systemd user services`.

To reproduce, you can try the following code inside `configuration.nix`:
- You need to have bluetooth speakers
- You need to replace `CC:14:BC:AD:F4:3E` with your speakers MAC address (use `bluetoothctl devices` to find out yours)
- You need to replace `userX` with your own user name
```
  # Case-1
  systemd.user.services.serviceX = {
    enable = true;
    wantedBy = [ "default.target" ];
    script = ''
      ${config.hardware.bluetooth.package}/bin/bluetoothctl connect CC:14:BC:AD:F4:3E
    '';
  };
```
```
  # Case-2
  systemd.user.services.userX-serviceX = {
    enable = true;
    wantedBy = [ "default.target" ];
    script = ''
      ${config.hardware.bluetooth.package}/bin/bluetoothctl connect CC:14:BC:AD:F4:3E
    '';
  };
```
The code above is meant to simply autoconnect my pc to my bluetooth speakers.

In `"Case-1"`, `"serviceX"` is any arbitrary name, and when I use this code, the service will get triggered, as soon as the PC boots up and shows the login screen. It will get triggered, even before I login. But then, when I try to login, the bluetooth connection will be disconnected automatically..

In `"Case-2"`, I prefix `"serviceX"` whith my own username followed by a dash (`"-"`), so the service name becomes `"userX-serviceX"`. And when I do this, the service will only get triggered after I login.

**Is this behaviour expected in both cases?
Should the service name really affect its behavior?**
Am I missing something??

I am using `NixOS 23.11` and `Gnome`, the system is up to date and nothing special is installed..

Plus one more thing, the documentation is a little bit irritating:
https://search.nixos.org/options?channel=23.11&show=systemd.user.services.%3Cname%3E.wantedBy&from=0&size=50&sort=relevance&type=packages&query=systemd.user.services
Especially this sentence:
`Likewise for user units (systemd.user.<name>.*) set it to ["default.target"] to make a unit start by default when the user <name> logs on.`
What does the `"*"` mean??
And what does `"<name>"` mean? **Is it the user name or the service name, I get the feeling it is used for both..**

![Bildschirmfoto vom 2024-04-04 10-41-23](https://github.com/NixOS/nixpkgs/assets/4227548/36b7edc4-d239-4690-a4f9-e93d2c6ced99)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/301488
