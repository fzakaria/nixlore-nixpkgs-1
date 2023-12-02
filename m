From: "artav4" <artav4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: FreshRSS : Unable to add extensions
Date: Sat, 02 Dec 2023 18:05:29 +0000
Message-ID: <271721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271721
X-GitHub-Login: artav4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I have built FreshRSS on NixOS but I am unable to load any extensions.
So actually, I have in my configuration.nix those lines:
```
services.freshrss = {
 enable = true;
 virtualHost = "rss.example.com";
 language = "fr";
 baseUrl = "";
 passwordFile = "/path/to/the/passwords/file";
};
```
FreshRSS is by default built in /var/lib/freshrss/ so I create the directory /var/lib/freshrss/extensions and gave the permissions to freshrss:freshrss. However, when I git clone and copy extensions, set their permissions, FreshRSS is not able to see them. I think that this is linked to the way the FreshRSS package is build, but I have no idea how to solve it by myself. I also tried modifying the php-fpm environment variables, but being a newbie, I don't know if I did right, I am just back to the starting point.

### Notify maintainers
@etu @Stunkymonkey

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.64, NixOS, 23.11 (Tapir), 23.11.928.50aa30a13c4a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"home-manager-23.11.tar.gz, nixos-23.11, sops-nix"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
### Priorities

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/271721
