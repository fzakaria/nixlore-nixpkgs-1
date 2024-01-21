From: "Ryan Cao" <70191398+ryanccn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ratchet: init at 0.7.0
Date: Sun, 21 Jan 2024 02:01:50 +0000
Message-ID: <282464.patch.70f6c4bb307c@nixpkgs.nixlore.dev>
In-Reply-To: <282464@nixpkgs.nixlore.dev>
References: <282464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282464/commits/70f6c4bb307cfd2b2081ff61f8eca4159cf79817
X-GitHub-Login: ryanccn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/ratchet/package.nix | 40 +++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/ra/ratchet/package.nix

diff --git a/pkgs/by-name/ra/ratchet/package.nix b/pkgs/by-name/ra/ratchet/package.nix
new file mode 100644
index 000000000000..6fa1bdff98d2
--- /dev/null
+++ b/pkgs/by-name/ra/ratchet/package.nix
@@ -0,0 +1,40 @@
+{ buildGoModule
+, fetchFromGitHub
+, lib
+}: buildGoModule rec {
+  pname = "ratchet";
+  version = "0.7.0";
+
+  src = fetchFromGitHub {
+    owner = "sethvargo";
+    repo = "ratchet";
+    rev = "v${version}";
+    hash = "sha256-iK5N0PvPW/55fU7H891wNWls5eJ30yH/sAf8gvzRygI=";
+  };
+
+  vendorHash = "sha256-0uaVd57Y5O4cF09uhk4o/P11d6xXNuIyptux0LSWzWE=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=github.com/sethvargo/ratchet/internal/version.name=ratchet"
+    "-X=github.com/sethvargo/ratchet/internal/version.version=${version}"
+    "-X=github.com/sethvargo/ratchet/internal/version.commit=${src.rev}"
+  ];
+
+  checkFlags =
+    let
+      skippedTests = [
+        "TestResolve" # requires network access
+        "TestLatestVersion" # requires network access
+      ];
+    in
+    [ "-skip" (lib.concatStringsSep "|" skippedTests) ];
+
+  meta = with lib; {
+    description = "A tool for securing CI/CD workflows with version pinning";
+    homepage = "https://github.com/sethvargo/ratchet";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ ryanccn ];
+  };
+}
