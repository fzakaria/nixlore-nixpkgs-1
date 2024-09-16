From: "AimPizza" <rickomo.us@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] todo-md-rs: init at 1.0.0
Date: Mon, 16 Sep 2024 14:47:58 +0000
Message-ID: <342321.patch.3b7df387258b@nixpkgs.nixlore.dev>
In-Reply-To: <342321@nixpkgs.nixlore.dev>
References: <342321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342321/commits/3b7df387258bbe5c4250245dd9a1f2c4de61a5ca
X-GitHub-Login: AimPizza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/todo-md-rs/package.nix | 32 ++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/to/todo-md-rs/package.nix

diff --git a/pkgs/by-name/to/todo-md-rs/package.nix b/pkgs/by-name/to/todo-md-rs/package.nix
new file mode 100644
index 000000000000..d73aa2aaf105
--- /dev/null
+++ b/pkgs/by-name/to/todo-md-rs/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "todo-md-rs";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "AimPizza";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-t/q00u3+3jr0T0RH+UCXjAovmxmLeVFljDgtKmhMczE=";
+  };
+
+  cargoHash = "sha256-0VYJ+jt8TEoK0E1V4IeJezPfSbbfuI2katvdh/XFfuo=";
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    $out/bin/todo help
+  '';
+
+  meta = with lib; {
+    description = "Cli todo tool to interact with markdown files";
+    homepage = "https://github.com/AimPizza/todo-md-rs";
+    license = licenses.gpl3Plus;
+    mainProgram = "todo";
+    maintainers = with maintainers; [ aimpizza ];
+  };
+}
