From: "Noah" <pro@noahcode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] foodfetch: init at 0.1.1
Date: Sat, 05 Apr 2025 01:21:18 +0000
Message-ID: <396172.patch.e16a290a9c13@nixpkgs.nixlore.dev>
In-Reply-To: <396172@nixpkgs.nixlore.dev>
References: <396172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396172/commits/e16a290a9c1316fd4d484b206d94d7f8a93a7164
X-GitHub-Login: noahfraiture
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply suggestions from code review

Co-authored-by: emaryn <197520219+emaryn@users.noreply.github.com>

fix

Update pkgs/by-name/fo/foodfetch/package.nix

Co-authored-by: awwpotato <153149335+awwpotato@users.noreply.github.com>

Update pkgs/by-name/fo/foodfetch/package.nix

Co-authored-by: awwpotato <153149335+awwpotato@users.noreply.github.com>
---
 pkgs/by-name/fo/foodfetch/package.nix | 40 +++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/fo/foodfetch/package.nix

diff --git a/pkgs/by-name/fo/foodfetch/package.nix b/pkgs/by-name/fo/foodfetch/package.nix
new file mode 100644
index 000000000000..83b2f0b9a864
--- /dev/null
+++ b/pkgs/by-name/fo/foodfetch/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  openssl,
+  pkg-config,
+  versionCheckHook,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "foodfetch";
+  version = "0.1.1";
+  src = fetchFromGitHub {
+    owner = "noahfraiture";
+    repo = "foodfetch";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-TUgj3zS18lCtkyxYrG4f156YqFSCGXzfbK6b+Owacto=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-ZPV6sDQHV+G0HxRAVlcilh4tCCQspTnxnH1aHxVP8tI=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ openssl ];
+
+  doInstallCheck = true;
+  nativeInstallCheck = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/noahfraiture/foodfetch/releases/tag/v${finalAttrs.version}";
+    description = "Yet another fetch to quickly get recipes";
+    homepage = "https://github.com/noahfraiture/foodfetch";
+    license = lib.licenses.mit;
+    mainProgram = "foodfetch";
+    maintainers = with lib.maintainers; [ noahfraiture ];
+  };
+})
