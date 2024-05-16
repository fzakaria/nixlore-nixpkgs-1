From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: samsung-unified-linux-driver hash mismatch
Date: Thu, 16 May 2024 13:38:08 +0000
Message-ID: <312209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312209
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`samsung-unified-linux-driver` fails building, giving the following error:
```console
$ nix-build --option build-use-chroot true -K -A samsung-unified-linux-driver
these 2 derivations will be built:
  /nix/store/xqmbyxa1r4xkfg6r7kgv58ll9pfzmqh1-UnifiedLinuxDriver-4.01.17.tar.gz.drv
  /nix/store/mp003g5qayicb25z510z1jjdd6c1mdbp-samsung-UnifiedLinuxDriver-4.01.17.drv
building '/nix/store/xqmbyxa1r4xkfg6r7kgv58ll9pfzmqh1-UnifiedLinuxDriver-4.01.17.tar.gz.drv'...

trying http://www.bchemnet.com/suldr/driver/UnifiedLinuxDriver-4.01.17.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  1495  100  1495    0     0   4694      0 --:--:-- --:--:-- --:--:--  4716
error: hash mismatch in fixed-output derivation '/nix/store/xqmbyxa1r4xkfg6r7kgv58ll9pfzmqh1-UnifiedLinuxDriver-4.01.17.tar.gz.drv':
         specified: sha256-oBuDuZy3cGhVNoXGXY5iZ4/rRQ8moCz7wC28i/e/Y+8=
            got:    sha256-+uUrypLeLe+CtOwtr3j2pyUkxnxU0Sr8Uwj9EtfHvww=
```

### Notify maintainers

@joko

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.9, NixOS, 24.05 (Uakari), 24.05.git.9604ac0efd12`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/312209
