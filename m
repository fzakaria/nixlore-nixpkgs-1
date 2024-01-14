From: "Industrial" <Industrial@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Yubikey Manager fails to build
Date: Sun, 14 Jan 2024 13:26:22 +0000
Message-ID: <280934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280934
X-GitHub-Login: Industrial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Yubikey Manager fails to build

### Steps To Reproduce
```
{
  settings,
  pkgs,
  ...
}: {
  services.udev.packages = with pkgs; [
    yubikey-personalization
  ];

  programs.gnupg.agent.enable = true;
  programs.gnupg.agent.enableSSHSupport = true;

  security.pam.services.login.u2fAuth = true;
  security.pam.services.sudo.u2fAuth = true;
}
```

```
error: builder for '/nix/store/qmrsbq2hx46g3gcabvx3fd5568xl0sqk-python3.11-yubikey-manager-4.0.9.drv' failed with exit code 1;
       last 10 log lines:
       >
       >     def __getattr__(self, attr: str) -> object:
       > >       obj = getattr(self._module, attr)
       > E       AttributeError: module 'OpenSSL.crypto' has no attribute 'load_pkcs12'
       >
       > /nix/store/ik0kva2c6iwjy4kx6ar730wc4447vskk-python3.11-cryptography-41.0.7/lib/python3.11/site-packages/cryptography/utils.py:71: AttributeError
       > =========================== short test summary info ============================
       > FAILED tests/test_util.py::TestUtilityFunctions::test_parse_pkcs12 - AttributeError: module 'OpenSSL.crypto' has no attribute 'load_pkcs12'
       > ================== 1 failed, 34 passed, 311 skipped in 0.56s ===================
       > /nix/store/v5irq7wvkr7kih0hhnch5nnv2dcq8c4f-stdenv-linux/setup: line 1557: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/qmrsbq2hx46g3gcabvx3fd5568xl0sqk-python3.11-yubikey-manager-4.0.9.drv'.
error: 1 dependencies of derivation '/nix/store/5yyd9vvrfmqzygzz4lcjld950apn00jj-yubikey-manager-qt-1.2.5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/in0dbnkn1cilcwm9dcnwnl7c6399h2g7-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wjjcn31mrxjsqw6lp0shlza7maysn34p-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ybkm7p6bdnn6m0kp8k8dwapcd1565kqy-yubikey-manager-qt-1.2.5-fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9zmnzggrys7fvr3zsy7k4hna3vif4cbv-home-manager-generation.drv' failed to build
```

### Expected behavior
Successful build.

### Notify maintainers
@benley @Lassulus @pinpox 

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.71, NixOS, 24.05 (Uakari), 24.05.20240113.9b19f5e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"home-manager, nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/280934
