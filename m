From: "jjhuff" <jjhuff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pulumi language plugin warning
Date: Fri, 02 Feb 2024 17:47:18 +0000
Message-ID: <285848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285848
X-GitHub-Login: jjhuff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Pulumi does some path comparison to ensure that its language plugin binaries 'match' its main cli -- essentially that they're installed in the same place. The `pulumi` package packages the languages separately and thus, the path comparison fails and pulumi spits out warnings:
```
    warning: using pulumi-language-nodejs from $PATH at /nix/store/v7qgln7y0ag3yq17c2rdpda6r392gr44-devenv-profile/bin/pulumi-language-nodejs
```
```
$ ls -l /nix/store/v7qgln7y0ag3yq17c2rdpda6r392gr44-devenv-profile/bin/pulumi*
lrwxrwxrwx 1 root root  68 Dec 31  1969 /nix/store/v7qgln7y0ag3yq17c2rdpda6r392gr44-devenv-profile/bin/pulumi -> /nix/store/sz30zi87gcb61rqd6dxhqb6kmz131w48-pulumi-3.93.0/bin/pulumi
lrwxrwxrwx 1 root root 100 Dec 31  1969 /nix/store/v7qgln7y0ag3yq17c2rdpda6r392gr44-devenv-profile/bin/pulumi-language-nodejs -> /nix/store/8scsrp9ff1fnyypwmbjb8ll2q4g8yg7x-pulumi-language-nodejs-3.93.0/bin/pulumi-language-nodejs
```

Pulumi bug with some extra discussion:
https://github.com/pulumi/pulumi/issues/14525

I'm a n00b on nix packaging, but would be be possible to have a single `pulumi` package with options to enable the plugins of your choosing?

@trundle
@veehaitch

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.0-91-generic, Ubuntu, 22.04.3 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.16.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/285848
