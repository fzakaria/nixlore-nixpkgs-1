From: "illode" <illode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Openobserve
Date: Thu, 25 Apr 2024 01:49:53 +0000
Message-ID: <306680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306680
X-GitHub-Login: illode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix shell nixpkgs#openobserve` on current nixpkgs unstable

### Build log
```
❯ nix shell nixpkgs#openobserve
error: builder for '/nix/store/8spcpy4jv87djwi9cig037l52072bkd2-openobserve-0.9.1.drv' failed with exit code 101;
       last 25 log lines:
       >    Compiling datafusion-common v35.0.0
       >    Compiling config v0.1.0 (/build/source/src/config)
       >    Compiling ingester v0.1.0 (/build/source/src/ingester)
       >    Compiling datafusion-expr v35.0.0
       >    Compiling datafusion-physical-expr v35.0.0
       >    Compiling datafusion-execution v35.0.0
       >    Compiling datafusion-sql v35.0.0
       >    Compiling datafusion-physical-plan v35.0.0
       >    Compiling datafusion-optimizer v35.0.0
       >    Compiling datafusion v35.0.0
       >    Compiling infra v0.1.0 (/build/source/src/infra)
       > error[E0599]: no method named `value` found for struct `std::collections::btree_map::Cursor` in the current scope
       >   --> src/common/infra/cluster.rs:85:34
       >    |
       > 85 |         if let Some(uuid) = iter.value() {
       >    |                                  ^^^^^ method not found in `Cursor<'_, u64, String>`
       >
       > error[E0599]: no method named `move_next` found for struct `std::collections::btree_map::Cursor` in the current scope
       >   --> src/common/infra/cluster.rs:88:14
       >    |
       > 88 |         iter.move_next();
       >    |              ^^^^^^^^^ method not found in `Cursor<'_, u64, String>`
       >
       > For more information about this error, try `rustc --explain E0599`.
       > error: could not compile `openobserve` (lib) due to 2 previous errors
       For full logs, run 'nix log /nix/store/8spcpy4jv87djwi9cig037l52072bkd2-openobserve-0.9.1.drv'.
```
### Notify maintainers
@happysalada

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.7-zen1-1-zen, Arch Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.21.2`
 - nixpkgs: `/home/illode/.nix-defexpr/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/306680
