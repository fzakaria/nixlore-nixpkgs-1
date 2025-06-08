From: "ipoupaille" <ipoupaille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cnijfilter_2_80 cause local compilation of gcc13
Date: Sun, 08 Jun 2025 09:12:16 +0000
Message-ID: <414958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414958
X-GitHub-Login: ipoupaille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my environment, installation of cnijfilter_2_80 cause compilation of gcc13 (I stopped it).
To avoid it,  I wrote the following overlay:

```nix
self: super: {
  cnijfilter_2_80 =
    (super.cnijfilter_2_80.override {
      gcc13Stdenv = self.withCFlags [ "-std=gnu90" ] self.pkgsi686Linux.stdenv;
    });
}
```
For now, it is working (mp210 printer).

@jerith666
@talyz

---
GitHub: https://github.com/NixOS/nixpkgs/issues/414958
