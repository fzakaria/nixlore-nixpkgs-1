From: "StarrFox" <StarrFox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: yazi
Date: Mon, 29 Jan 2024 23:52:56 +0000
Message-ID: <284871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284871
X-GitHub-Login: StarrFox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix build github:NixOS/nixpkgs/nixos-23.11#yazi`

### Build log
```
       > error[E0599]: no method named `as_encoded_bytes` found for reference `&OsStr` in the current scope
       >   --> yazi-shared/src/fs/path.rs:51:24
       >    |
       > 51 |     let b = p.as_os_str().as_encoded_bytes();
       >    |                           ^^^^^^^^^^^^^^^^ method not found in `&OsStr`
       >
       > error[E0599]: no method named `as_encoded_bytes` found for reference `&OsStr` in the current scope
       >    --> yazi-shared/src/fs/url.rs:110:51
       >     |
       > 110 |         let path = percent_encode(self.path.as_os_str().as_encoded_bytes(), ENCODE_SET);
       >     |                                                         ^^^^^^^^^^^^^^^^ method not found in `&OsStr`
       >
       > error[E0599]: no method named `as_encoded_bytes` found for reference `&OsStr` in the current scope
       >    --> yazi-shared/src/fs/url.rs:149:40
       >     |
       > 149 |         self.file_name().map_or(false, |s| s.as_encoded_bytes().starts_with(&[b'.']))
       >     |                                              ^^^^^^^^^^^^^^^^ method not found in `&OsStr`
       >
       > For more information about this error, try `rustc --explain E0599`.
       > error: could not compile `yazi-shared` (lib) due to 3 previous errors
```
### Additional context

`as_encoded_bytes` was added in rust `1.74.0` [see here](https://doc.rust-lang.org/std/ffi/struct.OsStr.html#method.as_encoded_bytes), but nixpkgs has `1.73.0`

### Notify maintainers

@matthiasbeyer @xyenon

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.72, NixOS, 23.11 (Tapir), 23.11.20240113.428544a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/284871
