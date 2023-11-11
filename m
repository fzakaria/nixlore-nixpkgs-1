From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libtesseract from Hydra is unsigned on Darwin
Date: Sat, 11 Nov 2023 04:30:11 +0000
Message-ID: <266778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266778
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

libtesseract from Hydra is unsigned on Darwin, causing binaries that use it to segfault.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-build -A tesseract`
2. Run any binary that uses libtesseract, or run the command below

### Expected behavior
For it to be properly codesigned

### Additional context
```
$ codesign -vv /nix/store/xnh14k032s1y2jbp27c46bszi5lgr9hn-tesseract-5.3.3/lib/libtesseract.5.dylib
/nix/store/xnh14k032s1y2jbp27c46bszi5lgr9hn-tesseract-5.3.3/lib/libtesseract.5.dylib: invalid signature (code or signature have been modified)
In architecture: arm64
```

This *may* just be a transient Hydra issue, as seen in https://github.com/NixOS/nixpkgs/issues/162795#issuecomment-1081406101, but I have no idea how this could be happening transiently.

### Notify maintainers

@schuelermine @NixOS/darwin-maintainers

### Metadata
Nixpkgs version: 02f05fceedefc00f90ecf27bda9e94ed2318aa50

---
GitHub: https://github.com/NixOS/nixpkgs/issues/266778
