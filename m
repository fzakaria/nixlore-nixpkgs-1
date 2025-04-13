From: "Tyler Cook" <10459406+cilki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sledtool: init at 0.1.3
Date: Sun, 13 Apr 2025 16:09:20 +0000
Message-ID: <398402.patch.902a72c6b398@nixpkgs.nixlore.dev>
In-Reply-To: <398402@nixpkgs.nixlore.dev>
References: <398402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398402/commits/902a72c6b398e947f27ab94e15ffe83e3f6c5557
X-GitHub-Login: cilki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/sledtool/package.nix | 31 ++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/sl/sledtool/package.nix

diff --git a/pkgs/by-name/sl/sledtool/package.nix b/pkgs/by-name/sl/sledtool/package.nix
new file mode 100644
index 000000000000..a6767217312e
--- /dev/null
+++ b/pkgs/by-name/sl/sledtool/package.nix
@@ -0,0 +1,31 @@
+{
+  fetchFromGitHub,
+  rustPlatform,
+  lib,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "sledtool";
+  version = "0.1.3";
+
+  cargoHash = "sha256-BrI4Xq3Kuj06aPKSXNhCKCWZurO1npIsbBil3MrbQfk=";
+
+  src = fetchFromGitHub {
+    owner = "vi";
+    repo = "sledtool";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-8D1zrRecU3s4EWKRAnnQ8Ga/kvKR0TCG6agoBCw+bEI=";
+  };
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    mainProgram = "sledtool";
+    description = "CLI tool to work with Sled key-value databases";
+    homepage = "https://github.com/vi/sledtool";
+    changelog = "https://github.com/vi/sledtool/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ cilki ];
+  };
+})
