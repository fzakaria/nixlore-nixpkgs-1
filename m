From: "bittner" <bittner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ferdium: Autostarts even though not part of active system generation
Date: Sun, 27 Apr 2025 15:14:05 +0000
Message-ID: <402309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402309
X-GitHub-Login: bittner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

After installing and uninstalling [ferdium](https://search.nixos.org/packages?channel=unstable&show=ferdium&from=0&size=50&sort=relevance&type=packages&query=ferdium) (as a system package via `nixos-rebuild`) the Ferdium Electron app still autostarts when booting the computer, immediately after logging in to the (GNOME) desktop.

### Steps to reproduce

1. Add `ferdium` to your NixOS configuration, e.g. `{ pkgs, ... }: { environment.systemPackages = [ pkgs.ferdium ]; }`
2. Rebuild your system, e.g. `sudo nixos-rebuild switch --flake .#$HOST`
3. Start the Ferdium app
4. Check the Settings (the option "Start Ferdium at system boot" is likely already active)
5. **Remove** `ferdium` from your NixOS configuration
6. Rebuild your system again
7. (Re)boot your system
8. Log in with your user account to your (GNOME) desktop

The Ferdium app will autostart immediately.

### Expected behaviour

Ferdium should not start. It shouldn't even be _possible_ to start it!

### Additional context

In the terminal, the following process information can be seen (to identify the generation the application belongs to):
```console
$ ps fax | grep ferdi
   2366 ?        Sl     0:11  |   \_ /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0/opt/Ferdium/.ferdium-wrapped
   2494 ?        S      0:00  |       \_ /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0/opt/Ferdium/.ferdium-wrapped --type=zygote --no-zygote-sandbox
   2815 ?        Sl     0:12  |       |   \_ /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0/opt/Ferdium/.ferdium-wrapped --type=gpu-process --enable-crash-reporter=1e018bc3-35fb-412e-a5f7-8625c138f89d,no_channel --user-data-dir=/home/peter/.config/Ferdium --gpu-preferences=UAAAAAAAAAAgAAAEAAAAAAAAAAAAAAAAAABgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAQAAABAAAAAAAAAAEAAAAAAAAAAIAAAAAAAAAAgAAAAAAAAA --use-gl=angle --use-angle=swiftshader-webgl --shared-files --field-trial-handle=3,i,15902541112680882592,471398606172114780,262144 --disable-features=CrossOriginOpenerPolicy,SpareRendererForSitePerProcess --variations-seed-version
   2496 ?        S      0:00  |       \_ /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0/opt/Ferdium/.ferdium-wrapped --type=zygote
   2500 ?        S      0:00  |       |   \_ /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0/opt/Ferdium/.ferdium-wrapped --type=zygote
   2784 ?        Sl     0:02  |       \_ /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0/opt/Ferdium/.ferdium-wrapped --type=utility --utility-sub-type=network.mojom.NetworkService --lang=de --service-sandbox-type=none --enable-crash-reporter=1e018bc3-35fb-412e-a5f7-8625c138f89d,no_channel --user-data-dir=/home/peter/.config/Ferdium --shared-files=v8_context_snapshot_data:100 --field-trial-handle=3,i,15902541112680882592,471398606172114780,262144 --disable-features=CrossOriginOpenerPolicy,SpareRendererForSitePerProcess --variations-seed-version
   2788 ?        Sl     0:35  |       \_ /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0/opt/Ferdium/.ferdium-wrapped --type=renderer --enable-crash-reporter=1e018bc3-35fb-412e-a5f7-8625c138f89d,no_channel --user-data-dir=/home/peter/.config/Ferdium --app-path=/nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0/opt/Ferdium/resources/app.asar --no-sandbox --no-zygote --lang=de --num-raster-threads=4 --enable-main-frame-before-activation --renderer-client-id=4 --time-ticks-at-unix-epoch=-1745751638539763 --launch-time-ticks=26523875 --shared-files=v8_context_snapshot_data:100 --field-trial-handle=3,i,15902541112680882592,471398606172114780,262144 --disable-features=CrossOriginOpenerPolicy,SpareRendererForSitePerProcess --variations-seed-version
```
Yet, there is no Ferdium application installed that can be started (easily) by a user. Neither in the GNOME applications (`Super` key + "ferdi") nor in the terminal.
```console
$ ferdium             
ferdium: command not found
```
Double-check: The command is available, though, when installing the package in a Nix shell.
```console
$ nix shell nixpkgs#ferdium
$ ferdium             
Checking for beta autoupdate feature for deb/rpm distributions
Found package-type: deb
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.24, NixOS, 25.05 (Warbler), 25.05.20250423.d916277`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.2`
 - nixpkgs: `/nix/store/pnq46j0d1srv5swamdih5bvzwfv7xdgr-source`

### Notify maintainers

| User | Author of | Change |
|---|---|---|
| @tanya1866 | 7.0.1 update | b1bc2389d414a5baf5b21d27fb9096e32852c1a1 |
| @andresilva | 7.0.0 update | 68abfed4469dd0da9a060a69fbf0a80e5a94cdec |
| @herobrauni | 6.7.7 update | 6ad50a226111a025c6f8f1a55d8844cee91b41c1 |
| @anriha | 6.7.6 update | d9bfa1a33fd7a6319a3475b26877db0a1e9c7df7 |
| @autrimpo | custom update script | 61c299f1123a0ce94c276737d861d3a3908edbf2 |
| @Mic92 | update script | ae1b465987dcf9fb85d6c428e81d513983d59bc5 |
| @magnouvean
 @SuperSandro2000 | original authors | 4d9b321b1a9d2049cf872af58ea4c171571622b5 |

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
GitHub: https://github.com/NixOS/nixpkgs/issues/402309
