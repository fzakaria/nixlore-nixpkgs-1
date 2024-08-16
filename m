From: "havaker" <havaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `boot.initrd.clevis.devices.<name>.secretFile` leaks the secret into nix store
Date: Fri, 16 Aug 2024 12:26:49 +0000
Message-ID: <335105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335105
X-GitHub-Login: havaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`boot.initrd.clevis.devices.<name>.secretFile` has a type of  `path` in NixOS 24.05. This means that every `*.jwe` file used with this option ends up in world-readable nix store.

### Why this seems disturbing?

To the best of my knowledge, when using a Tang pin, the `*.jwe` file contains everything needed for an interaction with the Tang server that results in key decryption.

To validate this thesis, I've set up an experiment with 2 machines: S that acted as a Tang server and C that used Clevis to decrypt a LUKS partition on boot. After C performed successful unattended boot, I've logged in as an unprivileged user and run:
```sh
find /nix/store -name '*.jwe' -execdir clevis decrypt {} ';'
```
It printed the LUKS passphrase. I also tried copying the `*.jwe` file to another machine (that was able to contact the Tang server), run `clevis decrypt < *.jwe` there, and also recovered LUKS passphrase.

### Recommendations

In the [_Security Considerations_ subsection of Tang's readme](https://github.com/latchset/tang/tree/02105756ee2a3afbd7065a47664d202788c9b584?tab=readme-ov-file#security-considerations) it is said that:
> it is of utmost importance that the client protect `cJWK` from prying eyes. This may include device permissions, filesystem permissions, security frameworks (such as SELinux) or even the use of hardware encryption such as a TPM.

Looking at the above experiment, it seems to me that the `cJWK` can be read from the `*.jwe` file; therefore, this file should be treated as a proper secret and not included in the nix store.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/335105
