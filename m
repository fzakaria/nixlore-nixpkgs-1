From: "TudbuT" <forge-public@mail.tudbut.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] revpfw3: init at 0.4.0
Date: Fri, 06 Sep 2024 22:17:55 +0000
Message-ID: <340204.patch.397f2f83da97@nixpkgs.nixlore.dev>
In-Reply-To: <340204@nixpkgs.nixlore.dev>
References: <340204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340204/commits/397f2f83da974c897342f421365cd1aa2c0201c9
X-GitHub-Login: TudbuT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/revpfw3/package.nix | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/re/revpfw3/package.nix

diff --git a/pkgs/by-name/re/revpfw3/package.nix b/pkgs/by-name/re/revpfw3/package.nix
new file mode 100644
index 000000000000..d7ae4ac43fbe
--- /dev/null
+++ b/pkgs/by-name/re/revpfw3/package.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  fetchgit,
+  rustPlatform,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "revpfw3";
+  version = "0.4.0";
+
+  src = fetchgit {
+    url = "https://git.tudbut.de/tudbut/revpfw3";
+    rev = "v${version}";
+    hash = "sha256-v8BtgQYdELui5Yu8kpE5f97MSo/WhNah+e1xXhZGJwM=";
+  };
+
+  cargoHash = "sha256-0AVp6fQq/NCkvKcK5ALbFNxNkt0NgbOmGlmDBGxwONQ=";
+
+  meta = {
+    description = "Reverse proxy to bypass the need for port forwarding";
+    homepage = "https://git.tudbut.de/tudbut/revpfw3";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ tudbut ];
+    mainProgram = "revpfw3";
+  };
+}
