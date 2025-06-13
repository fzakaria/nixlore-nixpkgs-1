From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: edk2: overrideAttrs not working
Date: Fri, 13 Jun 2025 10:35:03 +0000
Message-ID: <416414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416414
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to be able to override edk2 like this:

```nix
some-edk2 = edk2.overrideAttrs (finalAttrs: {
  version = "202411";
  srcWithVendoring = fetchFromGitHub {
    owner = "tianocore";
    repo = "edk2";
    rev = "edk2-stable${edk2.version}";
    fetchSubmodules = true;
    hash = "sha256-KYaTGJ3DHtWbPEbP+n8MTk/WwzLv5Vugty/tvzuEUf0=";
  };
})
```

And use the resulting package for example by overriding OVMF to use it (some-edk2.mkDerivation should work).

There are two issues:
- self reference in edk2 doens't use finalAttrs but edk2 from let binding (fix in https://github.com/NixOS/nixpkgs/pull/416413)
- changes in edk2 aren't propageded to mkDerivation in passthru (not sure how to handle this)

@mjoerg

---
GitHub: https://github.com/NixOS/nixpkgs/issues/416414
