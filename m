From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: add darwin support
Date: Tue, 29 Apr 2025 17:15:57 +0000
Message-ID: <402861.c2839640577@nixpkgs.nixlore.dev>
In-Reply-To: <402861@nixpkgs.nixlore.dev>
References: <402861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402861#issuecomment-2839640577
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wgordon17 The derivation does not evaluate on Darwin, as `udev` is not a supported dependency.

The following patch fixes it:
```patch
diff --git a/pkgs/by-name/ka/kanidm/generic.nix b/pkgs/by-name/ka/kanidm/generic.nix
index 34ce17b4ecd4..2f03969cd6f2 100644
--- a/pkgs/by-name/ka/kanidm/generic.nix
+++ b/pkgs/by-name/ka/kanidm/generic.nix
@@ -94,13 +94,16 @@ rustPlatform.buildRustPackage rec {
     installShellFiles
   ];
 
-  buildInputs = [
-    udev
-    openssl
-    sqlite
-    pam
-    rust-jemalloc-sys
-  ];
+  buildInputs =
+    [
+      openssl
+      sqlite
+      pam
+      rust-jemalloc-sys
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      udev
+    ];
 
   # The UI needs to be in place before the tests are run.
   postBuild =

```

Note: indentation / format is from `nixfmt-rfc-style`.
Note II: Labels on the right should say: `rebuild-darwin: 1` if - after evaluation - the package can actually be built

---

Could you please untick the “Built on platform(s): Darwin” box—or update the dependency—unless you’ve actually built it locally on macOS?

In general, it’s best to tick a platform in the checklist only after you’ve attempted a local build on that platform.
