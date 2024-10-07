From: "DrPyser" <DrPyser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sngrep package is missing SSL support despite including openssl dependency
Date: Mon, 07 Oct 2024 00:19:09 +0000
Message-ID: <346971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346971
X-GitHub-Login: DrPyser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Despite including openssl dependencies in its expression, the sngrep package does not include the build flags required to include support for SSL connections sniffing.

https://github.com/NixOS/nixpkgs/blob/c1bdc0da2357412ec8531271263fe3d86a723384/pkgs/applications/networking/sniffers/sngrep/default.nix#L28-L41

The sngrep repo specifies to use the option `--with-openssl` when wanting to support SSL and building against openssl.
https://github.com/irontec/sngrep/blob/6ee2c9ca551508d620d9bf1d02bcff231da00455/README#L43

### Steps To Reproduce

1. Build/install the nix package: `nix profile install nixpkgs#sngrep`
2. try and use SSL support, e.g. `sudo sngrep -k /tmp/ssl.key`
3. See error message from sngrep:
```
sngrep is not compiled with SSL support.
```
### Expected behavior
sngrep package is built with SSL support by default(or an alternative version with SSL support is available).

### Notify maintainers

@JorisE

---
GitHub: https://github.com/NixOS/nixpkgs/issues/346971
