From: "luftmensch-luftmensch" <valentinobocchetti59@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] poptop: init at 0.1.8
Date: Thu, 22 Aug 2024 10:51:27 +0000
Message-ID: <336519.patch.4405a20ab07d@nixpkgs.nixlore.dev>
In-Reply-To: <336519@nixpkgs.nixlore.dev>
References: <336519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336519/commits/4405a20ab07d0aea6caac5324c8344902b654d9f
X-GitHub-Login: RCoeurjoly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/poptop/package.nix | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/po/poptop/package.nix

diff --git a/pkgs/by-name/po/poptop/package.nix b/pkgs/by-name/po/poptop/package.nix
new file mode 100644
index 000000000000..8796c2b16272
--- /dev/null
+++ b/pkgs/by-name/po/poptop/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+let
+  pname = "poptop";
+  version = "0.1.8";
+in
+buildGoModule {
+  inherit pname version;
+
+  src = fetchFromGitHub {
+    owner = "bakks";
+    repo = "poptop";
+    rev = "v${version}";
+    hash = "sha256-CwJpkGNTDmtXfJx6GGz2XRU0fMeKl7I3fXm4BJ9MAQ4=";
+  };
+
+  vendorHash = "sha256-Ccvr+J+GDKnhlrlv0/kTaQYD986As7yb/h6Vyiuqjoc=";
+
+  meta = {
+    description = "Modern top command that charts system metrics like CPU load, network IO, etc in the terminal";
+    changelog = "https://github.com/bakks/poptop/releases/tag/v${version}";
+    homepage = "https://github.com/bakks/poptop";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ luftmensch-luftmensch ];
+    mainProgram = "poptop";
+  };
+}
