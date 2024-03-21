From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Proposal: refactor rust programs to remove dependancy on pkg-config
Date: Thu, 21 Mar 2024 03:45:21 +0000
Message-ID: <297610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297610
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

most rust packages depend on `pkg-config` so that the `openssl-sys` crate can find `openssl`.

however, one alternative is to tell it where openssl is directly:

```
  env = {
    OPENSSL_DIR = openssl.dev.outPath;
    OPENSSL_LIB_DIR = openssl.out.outPath + "/lib";
  };
```

if this attrset was added as a field on `openssl.passthru`, it could potentially be used by rust crates to speed up the build process a moderate amount.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/297610
