From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] wireguard-go: actually run tests
Date: Tue, 08 Apr 2025 02:49:06 +0000
Message-ID: <396987.patch.6396e1e8825d@nixpkgs.nixlore.dev>
In-Reply-To: <396987@nixpkgs.nixlore.dev>
References: <396987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396987/commits/6396e1e8825d532b4b658bda660c87645d9c6912
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

None of the tests are in the root directory (except for the code
formatting one), so they were never actually run until now.
---
 pkgs/by-name/wi/wireguard-go/package.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/by-name/wi/wireguard-go/package.nix b/pkgs/by-name/wi/wireguard-go/package.nix
index fbc5ad5ee595..4b08fd5f5e35 100644
--- a/pkgs/by-name/wi/wireguard-go/package.nix
+++ b/pkgs/by-name/wi/wireguard-go/package.nix
@@ -38,6 +38,21 @@ buildGoModule (
       "-w"
     ];
 
+    # No tests besides the formatting one are in root.
+    # We can't override subPackages per-phase (and we don't
+    # want to needlessly build packages that have build
+    # constraints), so just use the upstream Makefile (that
+    # runs `go test ./...`) to actually run the tests.
+    checkPhase = ''
+      runHook preCheck
+      export GOFLAGS=''${GOFLAGS//-trimpath/}
+      make test
+      runHook postCheck
+    '';
+
+    # Tests require networking.
+    __darwinAllowLocalNetworking = finalAttrs.doCheck;
+
     postInstall = ''
       mv $out/bin/wireguard $out/bin/wireguard-go
     '';
