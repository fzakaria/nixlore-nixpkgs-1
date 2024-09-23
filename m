From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] privatebin: init at 1.7.4
Date: Mon, 23 Sep 2024 17:45:33 +0000
Message-ID: <344014.patch.11a96562ba23@nixpkgs.nixlore.dev>
In-Reply-To: <344014@nixpkgs.nixlore.dev>
References: <344014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344014/commits/11a96562ba23dc9e6e669d7ab53d71405bc03292
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/privatebin/package.nix | 32 ++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/pr/privatebin/package.nix

diff --git a/pkgs/by-name/pr/privatebin/package.nix b/pkgs/by-name/pr/privatebin/package.nix
new file mode 100644
index 000000000000..61fc7937b627
--- /dev/null
+++ b/pkgs/by-name/pr/privatebin/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  nixosTests,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "privatebin";
+  version = "1.7.4";
+  src = fetchFromGitHub {
+    owner = "PrivateBin";
+    repo = "PrivateBin";
+    rev = "refs/tags/${finalAttrs.version}";
+    hash = "sha256-RFP6rhzfBzTmqs4eJXv7LqdniWoeBJpQQ6fLdoGd5Fk=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out
+    cp -R $src/* $out
+    runHook postInstall
+  '';
+
+  meta = {
+    changelog = "https://github.com/PrivateBin/PrivateBin/releases/tag/${finalAttrs.version}";
+    description = "Minimalist, open source online pastebin where the server has zero knowledge of pasted data.";
+    homepage = "https://privatebin.info";
+    license = lib.licenses.gpl2;
+    maintainers = [ lib.maintainers.savyajha ];
+  };
+})
