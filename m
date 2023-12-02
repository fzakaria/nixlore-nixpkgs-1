From: "tu-maurice" <tu-maurice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: claws-mail: plugins fail to load after update
Date: Sat, 02 Dec 2023 20:10:09 +0000
Message-ID: <271741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271741
X-GitHub-Login: tu-maurice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
claws-mail saves the enabled plugins into its configuration under ~/.claws-mail/clawsrc. It does that by saving the absolute paths to the shared libraries which implement the plugins. Due to that claws-mail continues to use the plugins from a previous derivation, after installing a new claws-mail derivation, e.g. due to updates.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install claws-mail from 23.05 branch
2. Start claws-mail and enable a few plugins
3. Install claws-mail from 23.11 branch or unstable
4. Make sure to delete the old derivation from 23.05
5. Start claws-mail
6. claws-mail fails to load plugins.

### Expected behavior
Claws Mail uses the plugins from the same derivation

### Notify maintainers
@fpletz @globin @orivej @oxzi @ajs124

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.63, NixOS, 24.05 (Uakari), 24.05.20231129.e92039b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - channels(madmaurice): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
### Priorities

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/271741
