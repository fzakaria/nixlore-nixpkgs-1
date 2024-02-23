From: "theduke" <theduke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: openobserve
Date: Fri, 23 Feb 2024 09:41:15 +0000
Message-ID: <290830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290830
X-GitHub-Login: theduke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

`nix shell nipkgs#openobserve`

On current nixpkgs nightly.

### Build log

```
❯ nix shell self#openobserve
warning: Ignoring setting 'auto-allocate-uids' because experimental feature 'auto-allocate-uids' is not enabled
warning: Ignoring setting 'impure-env' because experimental feature 'configurable-impure-env' is not enabled
error: builder for '/nix/store/54krrxb19xfy8lrypk1z9acp7jhnik63-openobserve-0.7.2.drv' failed with exit code 101;
       last 10 log lines:
       >    Compiling datafusion-physical-plan v33.0.0 (https://github.com/apache/arrow-datafusion.git?rev=b648d4e22e82989c65523e62312e1995a1543888#b648d4e2)
       >    Compiling datafusion-optimizer v33.0.0 (https://github.com/apache/arrow-datafusion.git?rev=b648d4e22e82989c65523e62312e1995a1543888#b648d4e2)
       >    Compiling datafusion v33.0.0 (https://github.com/apache/arrow-datafusion.git?rev=b648d4e22e82989c65523e62312e1995a1543888#b648d4e2)
       >    Compiling sqlx v0.7.2
       >    Compiling openobserve v0.7.1 (/build/source)
       > thread 'main' panicked at cargo-auditable/src/rustc_wrapper.rs:91:39:
       > called `Option::unwrap()` on a `None` value
       > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       > error: could not compile `openobserve` (lib)
       > warning: build failed, waiting for other jobs to finish...
       For full logs, run 'nix log /nix/store/54krrxb19xfy8lrypk1z9acp7jhnik63-openobserve-0.7.2.drv'.
```

### Notify maintainers

@happysalada 


### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.1, NixOS, 24.05 (Uakari), 24.05.20240121.612f972`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.19.3`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/290830
