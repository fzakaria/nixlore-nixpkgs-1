From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: system.autoUpgrade relies on deprecated functionality for flakes
Date: Sat, 19 Oct 2024 09:37:44 +0000
Message-ID: <349734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349734
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

```
nixos-upgrade-start[23857]: warning: '--update-input' is a deprecated alias for 'flake update' and will be removed in a future version.
```

Nix is in the process of removing the `--update-input` flag from `nix build`. It is currently marked as deprecated. When it is removed, auto updates configured according to the [community wiki](https://nixos.wiki/wiki/Automatic_system_upgrades) with:

```
system.autoUpgrade = {
  enable = true;
  flake = inputs.self.outPath;
  flags = [
    "--update-input"
    "nixpkgs"
    "-L" # print build logs
  ];
  dates = "02:00";
  randomizedDelaySec = "45min";
};
```

will fail, because the flags are passed to `nix build`, which will presumably reject these once they are removed.

Breaking automatic updates in this way is unfortunate, because if someone has a long term unattended system and automatic updates start to fail, this is a condition which won't recover without intervention. Future automatic updates won't be received, which could be a deeper problem if a user is relying on this to get new configurations to a fleet of machines.

What I think needs fixing:
- Some way to inform users they need to fix the configuration, probably an trace message or assertion detecting the flag at eval time.
- `system.autoUpgrade` could use a configuration option to update a flake, if there isn't a new one already (I didn't find it).
- Community Wiki updating with new instructions on how to configure autoUpgrade.

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/349734
