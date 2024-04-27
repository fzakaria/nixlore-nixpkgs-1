From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nginx-sso: move to 'pkgs/by-name'
Date: Sat, 27 Apr 2024 12:20:25 +0000
Message-ID: <307195.patch.6b581926000c@nixpkgs.nixlore.dev>
In-Reply-To: <307195@nixpkgs.nixlore.dev>
References: <307195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307195/commits/6b581926000c3f17400b564c4bc656c0fc24ea1f
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ng/nginx-sso/package.nix | 36 +++++++++++++++++++++++++++
 pkgs/servers/nginx-sso/default.nix    | 36 ---------------------------
 pkgs/top-level/all-packages.nix       |  2 --
 3 files changed, 36 insertions(+), 38 deletions(-)
 create mode 100644 pkgs/by-name/ng/nginx-sso/package.nix
 delete mode 100644 pkgs/servers/nginx-sso/default.nix

diff --git a/pkgs/by-name/ng/nginx-sso/package.nix b/pkgs/by-name/ng/nginx-sso/package.nix
new file mode 100644
index 000000000000..578d55b4477e
--- /dev/null
+++ b/pkgs/by-name/ng/nginx-sso/package.nix
@@ -0,0 +1,36 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, nixosTests
+}:
+
+buildGoModule rec {
+  pname = "nginx-sso";
+  version = "0.27.3";
+
+  src = fetchFromGitHub {
+    owner = "Luzifer";
+    repo = "nginx-sso";
+    rev = "v${version}";
+    hash = "sha256-8ZfNHjf5sbcBasu3o3AHCL0tGROixdNZkDF9yd/uPbs=";
+  };
+
+  vendorHash = "sha256-bquK6/xT+xhEGBDeNN3U1qwSxrHWQhdHNuw9RXoqM+8=";
+
+  postInstall = ''
+    mkdir -p $out/share
+    cp -R $src/frontend $out/share
+  '';
+
+  passthru.tests = {
+    inherit (nixosTests) nginx-sso;
+  };
+
+  meta = with lib; {
+    description = "SSO authentication provider for the auth_request nginx module";
+    homepage = "https://github.com/Luzifer/nginx-sso";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ ambroisie ];
+    mainProgram = "nginx-sso";
+  };
+}
diff --git a/pkgs/servers/nginx-sso/default.nix b/pkgs/servers/nginx-sso/default.nix
deleted file mode 100644
index 578d55b4477e..000000000000
--- a/pkgs/servers/nginx-sso/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{ lib
-, buildGoModule
-, fetchFromGitHub
-, nixosTests
-}:
-
-buildGoModule rec {
-  pname = "nginx-sso";
-  version = "0.27.3";
-
-  src = fetchFromGitHub {
-    owner = "Luzifer";
-    repo = "nginx-sso";
-    rev = "v${version}";
-    hash = "sha256-8ZfNHjf5sbcBasu3o3AHCL0tGROixdNZkDF9yd/uPbs=";
-  };
-
-  vendorHash = "sha256-bquK6/xT+xhEGBDeNN3U1qwSxrHWQhdHNuw9RXoqM+8=";
-
-  postInstall = ''
-    mkdir -p $out/share
-    cp -R $src/frontend $out/share
-  '';
-
-  passthru.tests = {
-    inherit (nixosTests) nginx-sso;
-  };
-
-  meta = with lib; {
-    description = "SSO authentication provider for the auth_request nginx module";
-    homepage = "https://github.com/Luzifer/nginx-sso";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ ambroisie ];
-    mainProgram = "nginx-sso";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4f87c5df60db..0848fa89b186 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26346,8 +26346,6 @@ with pkgs;
       if stdenv.cc.isClang then llvmPackages.stdenv else stdenv;
   };
 
-  nginx-sso = callPackage ../servers/nginx-sso { };
-
   immudb = callPackage ../servers/nosql/immudb { };
 
   influxdb = callPackage ../servers/nosql/influxdb { };
