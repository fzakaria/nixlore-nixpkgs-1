From: "alex-fu27" <alex-fu27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: omcompiler
Date: Fri, 12 Apr 2024 12:12:05 +0000
Message-ID: <303599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303599
X-GitHub-Login: alex-fu27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
In both nixos-23.11 d272ca50d1f7424fbfcd1e6f1c9e01d92f6da167 and current nixpkgs 4cba8b53da471aea2ab2b0c1f30a81e7c451f4b6 building `openmodelica.combined` will result in a build failure for `omcompiler-1.18.0`:

### Build log
[Full `nix log /nix/store/z14b8jvia0dwfn988ykhnmvq23f57ms0-omcompiler-1.18.0.drv`](https://gist.github.com/alex-fu27/7c62e33daf9da3c88cdb48ea2480d76d)

Basically, the problem occurs while running Clang:
```
src/netstream-storage.h:44:45: error: ISO C++17 does not allow dynamic exception specifications [-Wdynamic-exception-spec]
```

So I guess this has something to do with clang having been updated in clangStdenv?

### Notify maintainers

@balodja @grwlf 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.84, NixOS, 23.11 (Tapir), 23.11.20240406.e38d7cb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `""`
 - nixpkgs: `/run/current-system/pkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/303599
