From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Add Collabora Online
Date: Sun, 28 Jul 2024 18:57:01 +0000
Message-ID: <330708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330708
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

URL: https://www.collaboraonline.com

This PR adds Collabora Online Development Edition (CODE). CODE is a way to run LibreOffice in the browser. Continuation of #329525.

In this PR two things are introduced:
- A package `collabora-online`.
- A NixOS module to deploy it.

cc: @7c6f434c

fixes #333457

## How to run

This guide will let you run a NixOS VM with Collabora Online and Nextcloud. The purpose is to provide a quick start and to demonstrate that it works, so it's messy and insecure.

Note: I am still yet to figure out how to properly run host-accessible NixOS VMs[^1], and not port-forwarded ones. That's why the hostname of the host and the VM should match.

1. **Build VM**
   Grab this definition of NixOS VM and replace `myawesomehostname` with the hostname of your host. (the VM and the host should have the same hostname)

   `vm.nix````nix
   {
     myawesomehostname =
       { config, pkgs, ... }:
       {
         services.nextcloud = {
           enable = true;
           hostName = "myawesomehostname";
           config.adminpassFile = "/etc/nextcloud-admin-pass";
           extraApps = {
             inherit (config.services.nextcloud.package.packages.apps) richdocuments;
           };
         };
         environment.etc."nextcloud-admin-pass".text = "a";
   
         services.collabora-online = {
           enable = true;
           settings = {
             ssl.enable = false;
             ssl.termination = false;
           };
           aliasGroups = [ { host = "http://myawesomehostname"; } ];
         };
   
         systemd.services.nextcloud-setup-collabora = {
           after = [ "nextcloud-setup.service" ];
           wantedBy = [ "multi-user.target" ];
           path = [ config.services.nextcloud.occ ];
           serviceConfig = {
             Type = "oneshot";
             User = "nextcloud";
             ExecStart = pkgs.writeScript "nextcloud-setup-collabora.sh" ''
               #!${pkgs.runtimeShell}
               nextcloud-occ config:app:set richdocuments disable_certificate_verification --value yes
               nextcloud-occ richdocuments:setup --wopi-url=http://myawesomehostname:9980
             '';
           };
         };
   
         networking.firewall.enable = false;
         virtualisation = {
           forwardPorts = [
             {
               from = "host";
               guest.port = 80;
               host.port = 80;
             }
             {
               from = "host";
               guest.port = 9980;
               host.port = 9980;
             }
           ];
         };
   
         system.stateVersion = "24.05";
       };
   }
   ```
   Build it with the following command:
   ```sh
   nix-build \
       -I nixpkgs=/path/to/nixpkgs \
       "<nixpkgs/nixos/modules/installer/tools/nixos-build-vms/build-vms.nix>" \
       --argstr networkExpr "$PWD/vm.nix"
   ```
2. **Run VM**

   ```sh
   sudo ./result/bin/nixos-run-vms
   ```
   Sudo is required to bind the VM to port 80.

3. **Login**
   In a browser, go to `http://myawesomehostname`.
   It will prompt you with a login page. Enter `root` and `a`.

4. **Create a new document**
   In the top left corner select "Files", then "+ New", then "New Document". Press "Create".
   Click on the newly created document to open it.
   The Collabora Online editor should appear.

[^1]: They should use qemu's `-net tap`, I guess.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [x] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/330708
base-commit: c60562f3643f6c1604cba0c7177834266bd35af9
