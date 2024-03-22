From: "TomMD" <TomMD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PAM upgrade (?) broke empty password logins
Date: Fri, 22 Mar 2024 02:26:06 +0000
Message-ID: <297920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297920
X-GitHub-Login: TomMD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

If the configuration defines a user with a passwordless login (password = "") then new nix will not let that user log in with no password.

### Steps To Reproduce

Build an image using a recent rev of nixpkgs.

Ex some minimal OS:

```
{ pkgs
, lib ? pkgs.lib
, ...
}:

{
  isoImage.isoName = "small.iso";

  boot = {
    kernelPackages = pkgs.linuxPackages_latest;
    growPartition = true;
    kernelParams = [ "copytoram" "serial" "rd.shell=0" "rd.emergency=reboot" ];
    loader = {
      timeout = lib.mkForce 0;
      grub = {
        device = "/dev/sda";
        fsIdentifier = "provided";
      };
    };
  };

  users = {
    users = {
      simon = {
        isNormalUser = true;
        description = "Some fellow";
        password = "";
        extraGroups = [ ];
        uid = 1003;
      };
    };
  };

  powerManagement = {
    enable = true;
  };

  security.pam.services = {
    login.u2fAuth = false;
    sudo.u2fAuth = false;
  };

  environment = {
    etc."machine-id".text = "22222222222222222222222222222222";

    systemPackages = [
    ];
  };

  system = {
    stateVersion = "22.11";
  };
}
```

Ex: Build it

```
$ mkdir -p /tmp/minnix
$ cd /tmp/minnix
$ git clone https://github.com/nixos/nixpkgs
$ NIX_PATH="nixpkgs=/tmp/minnix/nixpkgs" nix-shell -p nixos-generators --run "nixos-generate -f iso -c ./min.nix -o result"
```

Run the image:

```
$ qemu-x86-64 ... your options of preference ... result/iso/*.iso
ex
$ qemu-system-x86_64  -nographic -cdrom result/iso/small.iso -m 8G -display curses
# consider selecting the 4th boot option, curses, when presented
```

Now log in. In the above I have a user "simon" with no password. You can not log in with no password with simon.

Bad commits include:

```
bad 00877cb59afcc3088a28e3280f6930b89cc62382
bad 9b6dcd65b36b55a4865de0a82f7979d4698d48d1
```

Good (functional nixpkgs with which 'simon' can log in) include:

```
cf57af7f537266c6e86f51cf1716aeb801a2d1cb
ea54b7d80a77d7b60392985acc8b2bbba79779e6
```

Possibly this is due to commit j

### Expected behavior
"simon" can login by just hitting 'enter' at the password prompt.

### Notify maintainers

@szlend maybe? @trofi ? This maintainer not-quite-lookup system is really not efficient.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/297920
