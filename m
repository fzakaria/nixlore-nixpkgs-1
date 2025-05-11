From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] dotool-udev-rules: init at 1.5
Date: Sun, 11 May 2025 20:29:09 +0000
Message-ID: <406262.patch.4b7729bd75a5@nixpkgs.nixlore.dev>
In-Reply-To: <406262@nixpkgs.nixlore.dev>
References: <406262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406262/commits/4b7729bd75a54406503d78e339a445c8712e06f0
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dotool-udev-rules/package.nix | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/do/dotool-udev-rules/package.nix

diff --git a/pkgs/by-name/do/dotool-udev-rules/package.nix b/pkgs/by-name/do/dotool-udev-rules/package.nix
new file mode 100644
index 000000000000..a44d1f98b309
--- /dev/null
+++ b/pkgs/by-name/do/dotool-udev-rules/package.nix
@@ -0,0 +1,26 @@
+{
+  stdenv,
+  dotool,
+}:
+
+## Usage
+# In NixOS, set programs.dotool.enable = true;
+
+stdenv.mkDerivation {
+  pname = "dotool-udev-rules";
+  inherit (dotool) version src;
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D 80-dotool.rules $out/lib/udev/rules.d/80-dotool.rules
+
+    runHook postInstall
+  '';
+
+  meta = dotool.meta // {
+    description = "UDev rules for dotool";
+  };
+}
