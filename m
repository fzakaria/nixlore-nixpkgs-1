From: =?utf-8?q?David_Chocholat=C3=BD?= <chocholaty.david@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jjui: init at 0-unstable-2024-12-10
Date: Mon, 09 Dec 2024 21:51:50 +0000
Message-ID: <363738.patch.918e19b581cb@nixpkgs.nixlore.dev>
In-Reply-To: <363738@nixpkgs.nixlore.dev>
References: <363738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363738/commits/918e19b581cb8706c7afe14ff9f2e2f2680e0473
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jj/jjui/package.nix | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/jj/jjui/package.nix

diff --git a/pkgs/by-name/jj/jjui/package.nix b/pkgs/by-name/jj/jjui/package.nix
new file mode 100644
index 000000000000..9ad1b3cd6bcd
--- /dev/null
+++ b/pkgs/by-name/jj/jjui/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+buildGoModule {
+  pname = "jjui";
+  version = "0-unstable-2024-12-10";
+
+  src = fetchFromGitHub {
+    owner = "idursun";
+    repo = "jjui";
+    rev = "525c8042a51710cdaefa91176af68a22ad0045bd";
+    hash = "sha256-WSlcJFLOe5UVvWubSPP391+AxepEa5M6GpmZnjYMjww=";
+  };
+
+  vendorHash = "sha256-kg5b3tzwyAhn00GwdUDf4OdYZvCJZHgkgpzHFWy5SxI=";
+
+  postFixup = ''
+    mv $out/bin/cmd $out/bin/jjui
+  '';
+
+  meta = {
+    description = "A TUI for Jujutsu VCS";
+    homepage = "https://github.com/idursun/jjui";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      adda
+    ];
+    mainProgram = "jjui";
+  };
+}
