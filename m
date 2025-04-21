From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] trickster: move to pkgs/by-name
Date: Mon, 21 Apr 2025 05:19:47 +0000
Message-ID: <400460.patch.d5caa0b7307f@nixpkgs.nixlore.dev>
In-Reply-To: <400460@nixpkgs.nixlore.dev>
References: <400460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400460/commits/d5caa0b7307fd96dcfc9ba12d4fcd20e21e63a63
X-GitHub-Login: armadilloT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trickster/package.nix | 55 +++++++++++++++++++++++++++
 pkgs/servers/trickster/trickster.nix  | 55 ---------------------------
 pkgs/top-level/all-packages.nix       |  3 --
 3 files changed, 55 insertions(+), 58 deletions(-)
 create mode 100644 pkgs/by-name/tr/trickster/package.nix
 delete mode 100644 pkgs/servers/trickster/trickster.nix

diff --git a/pkgs/by-name/tr/trickster/package.nix b/pkgs/by-name/tr/trickster/package.nix
new file mode 100644
index 000000000000..bcdfb989bee8
--- /dev/null
+++ b/pkgs/by-name/tr/trickster/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  go,
+  nixosTests,
+}:
+
+buildGoModule rec {
+  pname = "trickster";
+  version = "1.1.5";
+  rev = "4595bd6a1ae1165ef497251ad85c646dadc8a925";
+
+  src = fetchFromGitHub {
+    owner = "trickstercache";
+    repo = "trickster";
+    rev = "v${version}";
+    sha256 = "sha256-BRD8IF3s9RaDorVtXRvbKLVVVXWiEQTQyKBR9jFo1eM=";
+  };
+
+  vendorHash = null;
+
+  subPackages = [ "cmd/trickster" ];
+
+  ldflags =
+    [
+      "-extldflags '-static'"
+      "-s"
+      "-w"
+    ]
+    ++ (lib.mapAttrsToList (n: v: "-X main.application${n}=${v}") {
+      BuildTime = "1970-01-01T00:00:00+0000";
+      GitCommitID = rev;
+      GoVersion = "go${go.version}}";
+      GoArch = "${go.GOARCH}";
+    });
+
+  # Tests are broken.
+  doCheck = false;
+
+  passthru.tests = { inherit (nixosTests) trickster; };
+
+  meta = with lib; {
+    description = "Reverse proxy cache and time series dashboard accelerator";
+    mainProgram = "trickster";
+    longDescription = ''
+      Trickster is a fully-featured HTTP Reverse Proxy Cache for HTTP
+      applications like static file servers and web APIs.
+    '';
+    homepage = "https://trickstercache.org/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ _1000101 ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/servers/trickster/trickster.nix b/pkgs/servers/trickster/trickster.nix
deleted file mode 100644
index bcdfb989bee8..000000000000
--- a/pkgs/servers/trickster/trickster.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  go,
-  nixosTests,
-}:
-
-buildGoModule rec {
-  pname = "trickster";
-  version = "1.1.5";
-  rev = "4595bd6a1ae1165ef497251ad85c646dadc8a925";
-
-  src = fetchFromGitHub {
-    owner = "trickstercache";
-    repo = "trickster";
-    rev = "v${version}";
-    sha256 = "sha256-BRD8IF3s9RaDorVtXRvbKLVVVXWiEQTQyKBR9jFo1eM=";
-  };
-
-  vendorHash = null;
-
-  subPackages = [ "cmd/trickster" ];
-
-  ldflags =
-    [
-      "-extldflags '-static'"
-      "-s"
-      "-w"
-    ]
-    ++ (lib.mapAttrsToList (n: v: "-X main.application${n}=${v}") {
-      BuildTime = "1970-01-01T00:00:00+0000";
-      GitCommitID = rev;
-      GoVersion = "go${go.version}}";
-      GoArch = "${go.GOARCH}";
-    });
-
-  # Tests are broken.
-  doCheck = false;
-
-  passthru.tests = { inherit (nixosTests) trickster; };
-
-  meta = with lib; {
-    description = "Reverse proxy cache and time series dashboard accelerator";
-    mainProgram = "trickster";
-    longDescription = ''
-      Trickster is a fully-featured HTTP Reverse Proxy Cache for HTTP
-      applications like static file servers and web APIs.
-    '';
-    homepage = "https://trickstercache.org/";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ _1000101 ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a19045092b6e..cf1ac67e5bb8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13087,9 +13087,6 @@ with pkgs;
     withoutInitTools = true;
   };
 
-  # FIXME: `tcp-wrapper' is actually not OS-specific.
-  trickster = callPackage ../servers/trickster/trickster.nix { };
-
   trinsic-cli = callPackage ../tools/admin/trinsic-cli {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
