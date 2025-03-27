From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-point: init at 0.2.2
Date: Thu, 27 Mar 2025 21:39:41 +0000
Message-ID: <393833.patch.7617f8bcd44b@nixpkgs.nixlore.dev>
In-Reply-To: <393833@nixpkgs.nixlore.dev>
References: <393833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393833/commits/7617f8bcd44b58b25fcc13402c398dd7630e2214
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not to be confused with https://gitpoint.co/, an (abandoned?) GitHub mobile app.

`git-point` is a tool to set arbitrary refs without shooting yourself in the foot.

It's a porcelain around the plumbing off `git update-ref`.
---
 pkgs/by-name/gi/git-point/package.nix | 38 +++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/gi/git-point/package.nix

diff --git a/pkgs/by-name/gi/git-point/package.nix b/pkgs/by-name/gi/git-point/package.nix
new file mode 100644
index 000000000000..1fa90fd85f09
--- /dev/null
+++ b/pkgs/by-name/gi/git-point/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "git-point";
+  version = "0.2.2";
+
+  src = fetchFromGitHub {
+    owner = "Qyriad";
+    repo = "git-point";
+    rev = "v0.2.2";
+    hash = "sha256-mH++Ddfv+OqjRTTGhagAtnNZpD13OtKhAiGxh7Mu0lY=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-YwinEAJ8djCE2tHp8VcfcyHSa8rUn8RBnsdW0YqIM3o=";
+
+  postInstall = ''
+    mkdir -p "$out/share/man/man1"
+    "$out/bin/git-point" --mangen > "$out/share/man/man1/git-point.1"
+  '';
+
+  meta = {
+    homepage = "https://github.com/Qyriad/git-point";
+    description = "Set arbitrary refs without shooting yourself in the foot, a procelain `git update-ref`";
+    maintainers = [
+      lib.maintainers.qyriad
+      lib.maintainers.philiptaron
+    ];
+    license = [ lib.licenses.mit ];
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    platforms = lib.platforms.all;
+    mainProgram = "git-point";
+  };
+}
