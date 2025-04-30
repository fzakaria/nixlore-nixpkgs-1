From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vl-convert-python: init at 1.7.0
Date: Wed, 30 Apr 2025 21:44:04 +0000
Message-ID: <397233.c2843354952@nixpkgs.nixlore.dev>
In-Reply-To: <397233@nixpkgs.nixlore.dev>
References: <397233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397233#issuecomment-2843354952
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@antonmosich got it to build on darwin:

```diff
diff --git a/pkgs/development/python-modules/vl-convert-python/default.nix b/pkgs/development/python-modules/vl-convert-python/default.nix
index e46d763157c9..b8652df4f491 100644
--- a/pkgs/development/python-modules/vl-convert-python/default.nix
+++ b/pkgs/development/python-modules/vl-convert-python/default.nix
@@ -6,6 +6,7 @@
   protobuf,
   callPackage,
   librusty_v8 ? callPackage ./librusty_v8.nix { },
+  libffi,
 }:
 buildPythonPackage rec {
   pname = "vl-convert-python";
@@ -19,10 +20,12 @@ buildPythonPackage rec {
     hash = "sha256-dmfY05i5nCiM2felvBcSuVyY8G70HhpJP3KrRGQ7wq8=";
   };
 
+  patches = [ ./libffi-sys-system-feature.patch ];
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit src;
     name = "${pname}-${version}";
     hash = "sha256-t952WH6zq7POVvdX3fI7kXXfPiaAXjfsvoqI/aq5Fn0=";
+    inherit patches;
   };
 
   buildAndTestSubdir = "vl-convert-python";
@@ -35,6 +38,7 @@ buildPythonPackage rec {
   ];
 
   nativeBuildInputs = [ protobuf ];
+  buildInputs = [ libffi ];
 
   pythonImportsCheck = [ "vl_convert" ];
```

```diff
diff --git a/vl-convert-python/Cargo.toml b/vl-convert-python/Cargo.toml
index 3d24fa4..25020db 100644
--- a/vl-convert-python/Cargo.toml
+++ b/vl-convert-python/Cargo.toml
@@ -22,3 +22,5 @@ lazy_static = { workspace = true }
 futures = { workspace = true }
 pythonize = { workspace = true }
 tokio = { workspace = true }
+
+libffi = { version = "3.2.0", features = ["system"] }
```
