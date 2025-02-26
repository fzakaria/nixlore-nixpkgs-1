From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lintspec: fetch-cargo-vendor-util fails during build
Date: Wed, 26 Feb 2025 21:37:28 +0000
Message-ID: <385366.c2686256722@nixpkgs.nixlore.dev>
In-Reply-To: <385366@nixpkgs.nixlore.dev>
References: <385366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385366#issuecomment-2686256722
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please make the following changes to your nixpkgs repo:
```patch
diff --git a/pkgs/build-support/rust/fetch-cargo-vendor.nix b/pkgs/build-support/rust/fetch-cargo-vendor.nix
index ce015b099382..f10158d31805 100644
--- a/pkgs/build-support/rust/fetch-cargo-vendor.nix
+++ b/pkgs/build-support/rust/fetch-cargo-vendor.nix
@@ -62,6 +62,7 @@ let
         [
           fetchCargoVendorUtil
           cacert
+          (python3Packages.python.withPackages (ps: [ ps.requests ]))
         ]
         ++ lib.optionals allowGitDependencies [
           nix-prefetch-git
@@ -75,6 +76,12 @@ let
           cd "$cargoRoot"
         fi

+        cert=$(python3 -m requests.certs)
+        echo "The cert is: $cert"
+        cat "$cert"
+        echo "The cert is: $cert"
+        exit 1
+
         fetch-cargo-vendor-util create-vendor-staging ./Cargo.lock "$out"

         runHook postBuild
```

and run `nix-build -A cargo-auditable.cargoDeps.vendorStaging --check`

The question is: does it successfully do the `cat` step or does it just fail.
