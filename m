From: "soupdiver" <soupdiver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: newt-0.52.24 on darwin
Date: Mon, 09 Sep 2024 09:46:46 +0000
Message-ID: <340728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340728
X-GitHub-Login: soupdiver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *newt-0.52.24* on darwin

### Build log

```
error: builder for '/nix/store/3gjmcw2j4kafgnhn5mcywdkrf3xzrajn-newt-0.52.24.drv' failed with exit code 1;
       last 10 log lines:
       >         install -c -m 644 $mo //nix/store/2383v92yw3q9x7rqfywq0y68j7izfrpb-newt-0.52.24/share/locale/$l/LC_MESSAGES/newt.mo; \
       >     fi; \
       > done
       > make[1]: Leaving directory '/private/tmp/nix-build-newt-0.52.24.drv-0/newt-0.52.24/po'
       > Running phase: fixupPhase
       > checking for references to /private/tmp/nix-build-newt-0.52.24.drv-0/ in /nix/store/2383v92yw3q9x7rqfywq0y68j7izfrpb-newt-0.52.24...
       > gzipping man pages under /nix/store/2383v92yw3q9x7rqfywq0y68j7izfrpb-newt-0.52.24/share/man/
       > patching script interpreter paths in /nix/store/2383v92yw3q9x7rqfywq0y68j7izfrpb-newt-0.52.24
       > stripping (with command strip and flags -S) in  /nix/store/2383v92yw3q9x7rqfywq0y68j7izfrpb-newt-0.52.24/lib /nix/store/2383v92yw3q9x7rqfywq0y68j7izfrpb-newt-0.52.24/bin
       > error: /nix/store/r4z0c8m95f6gp0zyrcxg0mr6m9fmsnn0-cctools-binutils-darwin-16.0.6-973.0.1/bin/install_name_tool: changing install names or rpaths can't be redone for: /nix/store/2383v92yw3q9x7rqfywq0y68j7izfrpb-newt-0.52.24/bin/whiptail (for architecture arm64) because larger updated load commands do not fit (the program must be relinked, and you may need to use -headerpad or -headerpad_max_install_names)
       For full logs, run 'nix log /nix/store/3gjmcw2j4kafgnhn5mcywdkrf3xzrajn-newt-0.52.24.drv'.
error: 1 dependencies of derivation '/nix/store/q6j0h4mp0lpkwalbv9mz0ys8cpb35dd5-python3-3.11.9-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/yxwx10z8vnlrxxhl1svywsv3fn2gk2hi-byobu-6.12.drv' failed to build
error: 1 dependencies of derivation '/nix/store/llx5vgbv1yjiwisy321f3qq2kqgajxlw-system-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5iq0sdz3150qjkplbm68jbsz68cik3yn-darwin-system-24.05.20240903.6f6c45b+darwin4.7655918.drv' failed to build
```

### Additional context

Seems a macOS limitation with the long filename.

I worked around this on my system with an overlay:
```
pkgs = import nixpkgs {
        inherit system;
        overlays = [
          (self: super: {
            newt = super.newt.overrideAttrs (oldAttrs: rec {
              NIX_LDFLAGS = [ "-headerpad_max_install_names" ];
            });
          })
        ];
      };
```

### Notify maintainers

None specified

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"aarch64-darwin"`
 - host os: `Darwin 23.6.0, macOS 14.6.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/Users/felix/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/340728
