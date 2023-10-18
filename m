From: "maddiemort" <maddiemort@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `iosevka` (with custom build plan)
Date: Wed, 18 Oct 2023 12:24:47 +0000
Message-ID: <261820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261820
X-GitHub-Login: maddiemort
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:

1. build the following override of the `iosevka` package at nixpkgs commit 80e825ede84cd9b5b04db94b7173041d22156838:
    ```nix
    (pkgs.iosevka.override {
      set = "custom";
      privateBuildPlan = ''
        [buildPlans.iosevka-custom]
        family = "Iosevka Custom"
      '';
    })
    ```

### Build log

the error at the end of the [full log](https://gist.github.com/nerosnm/199febf13c891756431c107bb1d9ae9e) is:

```
/nix/store/9l9763p8b3wvadg7rk4akqm64fmhd2a5-bash-5.2-p15/bin/bash: ./gyp-mac-tool: /usr/bin/env: bad interpreter: Operation not permitted
make[1]: *** [deps/base64/base64.target.mk:170: /private/tmp/nix-build-nodejs-18.17.1.drv-0/node-v18.17.1/out/Release/libbase64.a] Error 126
```

### Additional context

this problem was introduced at commit 80e825ede84cd9b5b04db94b7173041d22156838 (determined by bisecting nixpkgs). i'm on an aarch64-darwin machine.

### Notify maintainers

maintainers:
- `iosevka`: @jfrankenau, @ttuegel, @babariviere, @rileyinman, @AluisioASG, @lunik1 
- `nodejs`: @cillianderoiste, @gilligan, @cko, @marsam
- author of commit 80e825ede84cd9b5b04db94b7173041d22156838: @tie

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.6.0, macOS 13.6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(soren): `"darwin, nixpkgs"`
 - nixpkgs: `/Users/soren/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/261820
