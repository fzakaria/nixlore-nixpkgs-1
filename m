From: "jecaro" <jecaro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.gi-ayatana-appindicator3: add dependency on libayatana-appindicator
Date: Tue, 28 Jan 2025 08:03:47 +0000
Message-ID: <377408.c2618165965@nixpkgs.nixlore.dev>
In-Reply-To: <377408@nixpkgs.nixlore.dev>
References: <377408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377408#issuecomment-2618165965
X-GitHub-Login: jecaro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Probably simpler to add a mapping for `ayatana-appindicator3-0.1` to cabal2nix.

If this is what you mean, that works too:

```diff
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 2be1a3cd0e20..a6d17391f3b7 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -124852,8 +124852,7 @@ self: {
        description = "libayatana-appindicator3 bindings";
        license = lib.licenses.lgpl21Only;
        hydraPlatforms = lib.platforms.none;
-       broken = true;
-     }) {ayatana-appindicator3 = null;};
+     }) {ayatana-appindicator3 = pkgs.libayatana-appindicator;};

   "gi-cairo" = callPackage
     ({ mkDerivation, base, bytestring, Cabal, cairo, containers
```

I understand `hackage-packages.nix` is generated from a script. So I was reluctant to edit it. Also reading the header of the file [`configuration-nix.nix`](https://github.com/NixOS/nixpkgs/blob/cc64e7b43fa5760a66dd2a34ac96844950687b4e/pkgs/development/haskell-modules/configuration-nix.nix#L9). 

```nix
# * passing native libraries that are not detected correctly by cabal2nix
```

It sounds to me like the right place to do this.

Anyway, I'm happy to submit whatever approach you think is the best. Please let me know which one I should choose.
