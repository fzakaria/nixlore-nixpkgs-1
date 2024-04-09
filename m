From: "flexiondotorg" <flexiondotorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OBS Studio librist support is not built
Date: Tue, 09 Apr 2024 12:53:47 +0000
Message-ID: <302826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302826
X-GitHub-Login: flexiondotorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When building OBS Studio RIST support is absent because `libcjson` is missing. I'll submit a PR that adds cjson to obs-studio.

### Steps To Reproduce

Steps to reproduce the behavior:

- `git clone https://github.com/NixOS/nixpkgs.git`
- `cd nixpkgs`
- `nix build .#obs-studio -L`

You'll see the following in the build logs:

```
obs-studio> Package libcjson was not found in the pkg-config search path.
obs-studio> Perhaps you should add the directory containing `libcjson.pc'
obs-studio> to the PKG_CONFIG_PATH environment variable
obs-studio> Package 'libcjson', required by 'librist', not found
obs-studio> Package libcjson was not found in the pkg-config search path.
obs-studio> Perhaps you should add the directory containing `libcjson.pc'
obs-studio> to the PKG_CONFIG_PATH environment variable
obs-studio> Package 'libcjson', required by 'librist', not found
obs-studio> Package libcjson was not found in the pkg-config search path.
obs-studio> Perhaps you should add the directory containing `libcjson.pc'
obs-studio> to the PKG_CONFIG_PATH environment variable
obs-studio> Package 'libcjson', required by 'librist', not found
obs-studio> Package libcjson was not found in the pkg-config search path.
obs-studio> Perhaps you should add the directory containing `libcjson.pc'
obs-studio> to the PKG_CONFIG_PATH environment variable
obs-studio> Package 'libcjson', required by 'librist', not found
```

### Expected behavior

OBS Studio has RIST support.

### Notify maintainers

@eclairevoyant @jb55 @MP2E @materus @fpletz

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.12, NixOS, 23.11 (Tapir), 23.11.20240406.e38d7cb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/wcg8s4srapl39ibwvhwiy5b7kvyjy7vq-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/302826
