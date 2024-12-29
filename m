From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lips: init at 1.0.0-beta.20
Date: Sun, 29 Dec 2024 18:29:18 +0000
Message-ID: <369206.patch.e6f803f58c8b@nixpkgs.nixlore.dev>
In-Reply-To: <369206@nixpkgs.nixlore.dev>
References: <369206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369206/commits/e6f803f58c8bebd51752750b11a201ad01b02b9a
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lips/package.nix | 38 ++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/li/lips/package.nix

diff --git a/pkgs/by-name/li/lips/package.nix b/pkgs/by-name/li/lips/package.nix
new file mode 100644
index 000000000000..447a3b467a15
--- /dev/null
+++ b/pkgs/by-name/li/lips/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+buildNpmPackage rec {
+  pname = "lips";
+  version = "1.0.0-beta.20";
+
+  src = fetchFromGitHub {
+    owner = "jcubic";
+    repo = "lips";
+    tag = version;
+    hash = "sha256-zvdtFfa+1Ols3TZSe2XCbGX9hColwGV/ReTJcTrrA4k=";
+  };
+
+  npmDepsHash = "sha256-7YeKTcBGsyiI6U0PeddAcs2x/O0LL/DT00KuSkqfy2A=";
+  npmInstallFlags = [ "--only=prod" ];
+  dontBuild = true; # dist folder is checked in
+  dontNpmBuild = true;
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  meta = {
+    description = "Powerful Scheme based Lisp in JavaScript";
+    homepage = "https://lips.js.org";
+    changelog = "https://github.com/jcubic/lips/releases/tag/${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ DimitarNestorov ];
+    platforms = lib.platforms.all;
+    mainProgram = "lips";
+  };
+}
