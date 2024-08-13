From: "NomAnor" <NomAnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: boto3 dependency is missing from authentik
Date: Tue, 13 Aug 2024 10:46:21 +0000
Message-ID: <334355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334355
X-GitHub-Login: NomAnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When the upload functionallity is enabled (when `MEDIA_DIR` is a mountpoint), the library `boto3` is unconditionally imported even when no s3 storage is used.

https://github.com/goauthentik/authentik/blob/ed49017f2d6d4da6895aaa4293729fa7c1c9ad92/authentik/root/storages.py#L9

This library is missing from the dependencies:
https://github.com/NixOS/nixpkgs/blob/73129ccba5ea1a4cf700dfc0a81e2cc6ccc27d21/pkgs/by-name/au/authentik/package.nix#L287

Uploading a file generates an event with the following error:
```
ImproperlyConfigured(\"Could not load Boto3's S3 bindings. No module named 'boto3'\")
```

### Notify maintainers
@jvanbruegge
@risson

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.39, NixOS, 24.05 (Uakari), 24.05.20240714.53e81e7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - nixpkgs: `/nix/store/hkv63lvykwr520xf8yv2gcw3s78fjfpd-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/334355
