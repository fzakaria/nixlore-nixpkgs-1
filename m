From: "luftmensch-luftmensch" <valentinobocchetti59@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jwtinfo: init at 0.4.4
Date: Tue, 27 Aug 2024 11:48:36 +0000
Message-ID: <337694.patch.2cb06bdea227@nixpkgs.nixlore.dev>
In-Reply-To: <337694@nixpkgs.nixlore.dev>
References: <337694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337694/commits/2cb06bdea2274f63d1364494148e9067e0e3e6f7
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jw/jwtinfo/package.nix | 30 +++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/jw/jwtinfo/package.nix

diff --git a/pkgs/by-name/jw/jwtinfo/package.nix b/pkgs/by-name/jw/jwtinfo/package.nix
new file mode 100644
index 000000000000..ad26d3b9ae99
--- /dev/null
+++ b/pkgs/by-name/jw/jwtinfo/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+let
+  pname = "jwtinfo";
+  version = "0.4.4";
+in
+rustPlatform.buildRustPackage {
+  inherit pname version;
+
+  src = fetchFromGitHub {
+    owner = "lmammino";
+    repo = "jwtinfo";
+    rev = "v${version}";
+    hash = "sha256-FDN9K7KnMro2BluHB7I0HTDdT9YXxi8UcOoBhKx/5dA=";
+  };
+
+  cargoHash = "sha256-iGvwuLiF8yGb4IxBxGH0M79SlNqZ5lpsXTNiVT7VGrU=";
+
+  meta = {
+    description = "Command-line tool to get information about JWTs";
+    homepage = "https://github.com/lmammino/jwtinfo";
+    changelog = "https://github.com/lmammino/jwtinfo/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ luftmensch-luftmensch ];
+    mainProgram = "jwtinfo";
+  };
+}
