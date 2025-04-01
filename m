From: "Andrew15-5" <Andrew15-5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/cupsd: CUPS cannot resolve mDNS printer addresses via avahi: System error
Date: Tue, 01 Apr 2025 19:03:32 +0000
Message-ID: <395253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395253
X-GitHub-Login: Andrew15-5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

I don't think this is reproducible, but here we go. I can `avahi-resolve -n <printer>.local` which resolves the IP address, but I can ping that name only when wired network is disabled, IP works either way. After some searching, I added this (and also the `lp` group):
```nix
  services.avahi = {
    nssmdns4 = true;
    nssmdns6 = true;
    publish = {
      enable = true;
      hinfo = true;
      workstation = true;
    };
  };
```
But I still can't print. The test page print shows in `journalctl` the 4 lines in the relevant log output. I tried with only Wi-Fi and with everything turned on as normal. The `cupsd` shows the same `System error` that I get from `ping` when wired connection is enabled. In http://localhost:631/admin/ I tried adding the found printer — that didn't work too. The only thing that works is manually adding the printer via `ipp://192.168.69.99/ipp` through the web GUI.

### Steps to reproduce

1. `services.printing.enable = true;`
2. Add `extraGroups = ["wheel" "lp"];`
3. Add the `avahi` config above
4. Rebuild
5. Reboot
6. Connect to printer via Wi-Fi
7. Wait for auto-added printer to show up
8. Print test page
9. See error in the logs

### Expected behavior

`cupsd` connects to the printer mDNS name with no errors and the printing job starts as well.

### Screenshots

_No response_

### Relevant log output
```console
journalctl

cupsd[1726]: longprintername: Unable to connect to <printer>.local:631: System error
cupsd[1726]: [Client 113] Returning IPP server-error-device-error for CUPS-Create-Local-Printer (ipp://localhost/) from localhost.
cupsd[1726]: REQUEST localhost - - "POST / HTTP/1.1" 200 300 CUPS-Create-Local-Printer server-error-device-error
.gnome-control-[13957]: An error has occurred during printing of test page - No such file or directory


/etc/nsswitch.conf

hosts:     mymachines mdns_minimal [NOTFOUND=return] files myhostname dns mdns
```
### Additional context

On other distro I just used the default auto-added printer, and on Android it just works (although the print quality is awful). I'm on GNOME.

I don't know how to debug any of this, so I created an issue just in case.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.0, NixOS, 25.05 (Warbler), 25.05.20250327.5e5402e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/xb087rbbnw0fdmx86s8wm86rh7da5afi-source`

### Notify maintainers

@matthewbauer

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/395253
