From: "mgdigital" <mgdigital@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: BUG: homepage-dashboard customJS config is not respected
Date: Tue, 19 Mar 2024 12:25:27 +0000
Message-ID: <297168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297168
X-GitHub-Login: mgdigital
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The `customJS` configuration of the homepage-dashboard service is not respected.

### Steps To Reproduce
Steps to reproduce the behavior:

1. Specify some custom javascript in the `customJS` option
2. See that the custom javascript is not loaded

### Expected behavior
The custom javascript should be loaded

### Additional context
I can see my custom javascript in `/etc/homepage-dashboard/custom.js`, but the loaded file `/api/config/custom.js` is blank (I suspect it is loading the empty file at `/var/lib/homepage-dashboard/custom.js`?)

If it makes any difference, I have the following as per the example, as it doesn't work without this:
```
  disabledModules = ["services/misc/homepage-dashboard.nix"];
  imports = ["${inputs.nixpkgs-unstable}/nixos/modules/services/misc/homepage-dashboard.nix"];
```
### Notify maintainers

@jnsgruk , btw many thanks for adding this module and for your informative blog post :)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.81, NixOS, 23.11 (Tapir), 23.11.20240314.878ef7d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.21.0`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/etc/nix/path/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/297168
