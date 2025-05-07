From: "xdevs23" <xdevs23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd: As of v257, transfer definitions should have the '.transfer' extension.
Date: Wed, 07 May 2025 22:02:32 +0000
Message-ID: <405074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405074
X-GitHub-Login: xdevs23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When running `systemd-sysupdate update` I get following message:
As of v257, transfer definitions should have the '.transfer' extension.

While this is technically not a bug, it is something that should be changed before NixOS 25.05 is released to make sure that the warning is gone.

Looking at `/etc/sysupdate.d` I can see that the .conf extension is used:
```
[admin@htpc:~]$ ls -la /etc/sysupdate.d/
total 1
dr-xr-xr-x 2 root root    55 Jan  1  1970 .
drwxrwxr-t 1 root nixbld 204 May  7 23:49 ..
-r--r--r-- 1 root root   205 Jan  1  1970 10-uki.conf
-r--r--r-- 1 root root   153 Jan  1  1970 20-store.conf
```
The `sysupdate.d(5)` manpage referenced by the documentation mentions:

> Each *.transfer file defines one transfer, i.e. describes one resource to update. Typically, multiple of these files (i.e. multiple of such transfers) are defined together, and are bound together by a common version identifier in order to update multiple resources at once on each update operation, for example to update a kernel, a root file system and a Verity partition in a single, combined, synchronized operation, so that only a combined update of all three together constitutes a complete update. We'll call such a collection of transfers a target. systemd-sysupdate always operates on a single target.

So the extension should be .transfer and not .conf.
This is caused by following line:

https://github.com/NixOS/nixpkgs/blob/a5dcfd719612ae6734607e45d58a19c8524ca90a/nixos/modules/system/boot/systemd/sysupdate.nix#L14

Which leads to the following:

https://github.com/NixOS/nixpkgs/blob/a5dcfd719612ae6734607e45d58a19c8524ca90a/nixos/lib/systemd-lib.nix#L912-L920

There you can see the `.conf` extension.

### Steps to reproduce

* Set up systemd-sysupdate transfers using `systemd.sysupdate.transfers` option
* Build the image (e. g. `nix build path:.#nixosConfigurations.<name>.config.system.build.image`)
* Install the image
* Run `systemd-sysupdate update` on the target device. You'll see the warning message.

You will need this snippet to make `systemd-sysupdate` available without using the entire path:
```nix
  environment.systemPackages = [
    (pkgs.runCommand "systemd-sysupdate" {} ''
      mkdir -p $out/bin
      ln -s ${config.systemd.package}/lib/systemd/systemd-sysupdate $out/bin
    '')
  ];
```
Note: It might be possible to just use `nix-shell -p systemd` and run the `systemd-sysupdate` binary directly.

### Expected behaviour

The warning should not appear

### Screenshots

_No response_

### Relevant log output
```console
[admin@htpc:~]$ sudo systemd-sysupdate update
As of v257, transfer definitions should have the '.transfer' extension.
Discovering installed instances…
Discovering available instances…
Determining installed update sets…
Determining available update sets…
No update needed.
```
### Additional context

Using this should be enough to trigger it, although you'll have to set up some things like UKI.
```nix
systemd.sysupdate = {
    enable = true;

    transfers = {
      "10-uki" = {
        Source = {
          MatchPattern = [
            "${config.boot.uki.name}_@v.efi.xz"
            "${config.boot.uki.name}_@v.efi"
          ];

          # Path = "https://...";
          # Type = "url-file";
          Path = "/var/updates/";
          Type = "regular-file";
        };

        Target = {
          MatchPattern = [
            "${config.boot.uki.name}_@v.efi"
          ];

          Path = "/EFI/Linux";
          PathRelativeTo = "boot";

          Type = "regular-file";
        };

        Transfer = {
          ProtectVersion = "%A";
        };
      };
    };
};
```
My config is here, for reference: https://gitlab.com/xdevs23/nixos/-/tree/e23c01848a4903d9775b2499ca3d1c31d34c3a36/

### System metadata

Unfortunately, I can't run that on the target device due to the read-only nature of the store but I extracted this from the repl:
```
{
  codeName = "Warbler";
  distroId = "htos";
  distroName = "Home Theater OS";
  extraLSBReleaseArgs = { ... };
  extraOSReleaseArgs = «repeated»;
  label = "25.05.20250505.3730d8a";
  release = "25.05";
  revision = "3730d8a308f94996a9ba7c7138ede69c1b9ac4ae";
  tags = [ ... ];
  variantName = null;
  variant_id = null;
  vendorId = "nixos";
  vendorName = "NixOS";
  version = "25.05.20250505.3730d8a";
  versionSuffix = ".20250505.3730d8a";
}
```
### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/405074
