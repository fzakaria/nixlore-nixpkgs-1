From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: qrencode
Date: Sat, 17 May 2025 07:44:55 +0000
Message-ID: <407834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407834
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Steps to reproduce

The source tar is no more available at
https://fukuchi.org/works/qrencode/qrencode-4.1.1.tar.gz

E.g.

    $ curl -I 'https://fukuchi.org/works/qrencode/qrencode-4.1.1.tar.gz'
    HTTP/1.1 404 Not Found
    Date: Sat, 17 May 2025 07:13:20 GMT
    Server: Apache/2.4.62 (Debian)
    Strict-Transport-Security: max-age=31536000
    Content-Type: text/html; charset=iso-8859-

However, we can download it from the official repository on GitHub as mentioned
in the [project's home page](https://web.archive.org/web/20250413215821/https://fukuchi.org/en/works/qrencode/).

**I am preparing a PR that I will submit shortly**


### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
these 5 derivations will be built:
  /nix/store/5198hpdc05igr9s5r9qgb20j4vf69ygh-libpng-1.6.43-apng.patch.gz.drv
  /nix/store/7xda5a1bk6liqg765g8hfq3bxl83lvmm-libpng-1.6.43.tar.xz.drv
  /nix/store/bxkd48fca9wg5j5wl4h3calgpci1m7d9-libpng-apng-1.6.43.drv
  /nix/store/d6xzqavsfyv3i86yfr7798fz4dr23nir-qrencode-4.1.1.tar.gz.drv
  /nix/store/p86mzhs2k998sdyzjaswz2874dx7ip8i-qrencode-4.1.1.drv
building '/nix/store/d6xzqavsfyv3i86yfr7798fz4dr23nir-qrencode-4.1.1.tar.gz.drv'...
building '/nix/store/5198hpdc05igr9s5r9qgb20j4vf69ygh-libpng-1.6.43-apng.patch.gz.drv'...
qrencode> trying https://fukuchi.org/works/qrencode/qrencode-4.1.1.tar.gz
libpng> trying https://downloads.sourceforge.net/libpng-apng/libpng-1.6.43-apng.patch.gz
qrencode>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
qrencode>                                  Dload  Upload   Total   Spent    Left  Speed
libpng>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
libpng>                                  Dload  Upload   Total   Spent    Left  Speed
libpng> 100   406  100   406    0     0    610      0 --:--:-- --:--:-- --:--:--   610
qrencode>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
qrencode> curl: (22) The requested URL returned error: 404
libpng> 100   391  100   391    0     0    446      0 --:--:-- --:--:-- --:--:--   446
qrencode> error: cannot download qrencode-4.1.1.tar.gz from any mirror
error: builder for '/nix/store/d6xzqavsfyv3i86yfr7798fz4dr23nir-qrencode-4.1.1.tar.gz.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/p86mzhs2k998sdyzjaswz2874dx7ip8i-qrencode-4.1.1.drv' failed to build
```

### Additional context

I encountered this issue while building on i686 Linux for which there is no cache and everything must be build from source, but it can be reproduced on x86_64 Linux too.

Build command:
```
nix build --verbose --print-build-logs --offline 'nixpkgs#qrencode'
```

### System metadata

i686 
 
- system: `"i686-linux"`
 - host os: `Linux 6.6.86, NixOS, 24.11 (Vicuna), 24.11.20250410.f9ebe33`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - nixpkgs: `f9ebe33a928b5d529c895202263a5ce46bdf12f7`

x86_64:

- system: `"x86_64-linux"`
 - host os: `Linux 6.6.86, NixOS, 24.11 (Vicuna), 24.11.20250410.f9ebe33`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - nixpkgs: `f9ebe33a928b5d529c895202263a5ce46bdf12f7`



### Notify maintainers


This package has **no maintainers** listed

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/407834
