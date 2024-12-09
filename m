From: "dbeecham" <dbeecham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `security.pam.u2f.settings.authfile` with `nixos-install` when using relative paths due to `pathInStore`
Date: Mon, 09 Dec 2024 14:33:25 +0000
Message-ID: <363593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363593
X-GitHub-Login: dbeecham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

[This](https://github.com/NixOS/nixpkgs/blob/e2605d0744c2417b09f8bf850dfca42fcf537d34/nixos/modules/security/pam.nix#L6) type is `pathInStore`, which [seems to](https://discourse.nixos.org/t/nixos-options-of-type-pathinstore-break-when-running-nixos-install/47429) break when running `nixos-install` due to some different way to specify the nix store.


## Steps To Reproduce

Steps to reproduce the behavior:

```
{
  security.pam.u2f.settings.authfile = ./u2f_keys;
}
```

```
error: A definition for option 'security.pam.services.chfn.rules.auth.u2f.settings.authfile' is not of type 'null or boolean or string or signed integer or path in the Nix store'. Definition values:
 - In '/nix/store/.../nixos/modules/security/pam.nix': /mnt/nix/store/...-source/nixos/host/u2f_keys
```

## Expected behavior

A NixOS installation


## Metadata

```
system: x86_64-linux
host os: Linux 6.6.63, NixOS, 24.11 (Vicuna), 24.11.710315.b681065d0919
multi-user: yes
sandbox: yes
version: nix-env (Nix) 2.24.10
```


## Notify maintainers

@majiir

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/363593
