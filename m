From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] primitive: init 0-unstable-2020-05-04
Date: Sun, 08 Dec 2024 21:50:44 +0000
Message-ID: <363381.patch.e5caf0f86228@nixpkgs.nixlore.dev>
In-Reply-To: <363381@nixpkgs.nixlore.dev>
References: <363381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363381/commits/e5caf0f862284c00c0cc58bc63fb379391ea4e8b
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/primitive/package.nix | 36 +++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/pr/primitive/package.nix

diff --git a/pkgs/by-name/pr/primitive/package.nix b/pkgs/by-name/pr/primitive/package.nix
new file mode 100644
index 000000000000..bd66964045ba
--- /dev/null
+++ b/pkgs/by-name/pr/primitive/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  fetchpatch,
+}:
+
+buildGoModule {
+  pname = "primitive";
+  version = "0-unstable-2020-05-04";
+
+  src = fetchFromGitHub {
+    owner = "fogleman";
+    repo = "primitive";
+    rev = "0373c216458be1c4b40655b796a3aefedf8b7d23";
+    hash = "sha256-stKb3tPP/pgHTfdyTmWwVj/hLjOHtFpvJxXgBhhWgPQ=";
+  };
+  vendorHash = "sha256-I3rhP87QJJxNM9D7JYo3BjG/1PhsDWbnK/NJTf4aqmI=";
+
+  patches = [
+    (fetchpatch {
+      name = "add-modules.patch";
+      url = "https://github.com/regularpoe/primitive/commit/2fa9b9f575ac2602e771c5263747bdbb48e9810b.patch";
+      hash = "sha256-TX3dGqVuY+qLh9EBg7oNVYWhGuETZHJdjPTroCDyZ74=";
+    })
+  ];
+
+  meta = {
+    description = "Reproducing images with geometric primitives";
+    homepage = "https://github.com/fogleman/primitive";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ stunkymonkey ];
+    mainProgram = "primitive";
+    platforms = lib.platforms.all;
+  };
+}
