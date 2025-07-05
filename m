From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wpprobe: init at 0.7.2
Date: Sat, 05 Jul 2025 11:38:00 +0000
Message-ID: <422693.patch.940e7eb9ff8e@nixpkgs.nixlore.dev>
In-Reply-To: <422693@nixpkgs.nixlore.dev>
References: <422693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422693/commits/940e7eb9ff8e2748d6df9472f3552952401b3abf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WordPress plugin enumeration tool

https://github.com/Chocapikk/wpprobe
---
 pkgs/by-name/wp/wpprobe/package.nix | 48 +++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/wp/wpprobe/package.nix

diff --git a/pkgs/by-name/wp/wpprobe/package.nix b/pkgs/by-name/wp/wpprobe/package.nix
new file mode 100644
index 000000000000..866956db428b
--- /dev/null
+++ b/pkgs/by-name/wp/wpprobe/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "wpprobe";
+  version = "0.7.2";
+
+  src = fetchFromGitHub {
+    owner = "Chocapikk";
+    repo = "wpprobe";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6aL1hK9oZYcBVQbfualIOsYrbMWTA1uV+fEKbOFaSHU=";
+  };
+
+  vendorHash = "sha256-KV6Ss0fN3xwm5Id7MAHMUjq9TsQbaInLjd5xcLKGX6U=";
+
+  nativeCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=github.com/Chocapikk/wpprobe/internal/utils.Version=v${finalAttrs.version}"
+  ];
+
+  doInstallCheck = true;
+
+  checkFlags = [
+    # Test requires network access
+    "-skip=TestUpdateWordfence"
+  ];
+
+  meta = {
+    description = "WordPress plugin enumeration tool";
+    homepage = "https://github.com/Chocapikk/wpprobe";
+    changelog = "https://github.com/Chocapikk/wpprobe/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "wpprobe";
+  };
+})
