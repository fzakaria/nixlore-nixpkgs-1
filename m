From: "genga" <genga898@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gomanagedocker: init at 1.4
Date: Tue, 08 Oct 2024 15:02:48 +0000
Message-ID: <347300.patch.454dd145513f@nixpkgs.nixlore.dev>
In-Reply-To: <347300@nixpkgs.nixlore.dev>
References: <347300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347300/commits/454dd145513f0fd9ce5c0b9457120a4562ffebf2
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gomanagedocker/package.nix | 41 ++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/go/gomanagedocker/package.nix

diff --git a/pkgs/by-name/go/gomanagedocker/package.nix b/pkgs/by-name/go/gomanagedocker/package.nix
new file mode 100644
index 000000000000..d31d435a7aa4
--- /dev/null
+++ b/pkgs/by-name/go/gomanagedocker/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  stdenv,
+  darwin,
+  xorg,
+}:
+let
+  version = "1.4";
+in
+buildGoModule {
+  pname = "gomanagedocker";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "ajayd-san";
+    repo = "gomanagedocker";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-oM0DCOHdVPJFWgmHF8yeGGo6XvuTCXar7NebM1obahg=";
+  };
+
+  vendorHash = "sha256-M/jfQWCBrv7hZm450yLBmcjWtNSCziKOpfipxI6U9ak=";
+
+  buildInputs =
+    lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Cocoa ]
+    ++ lib.optionals stdenv.isLinux [ xorg.libX11 ];
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "TUI tool to manage your docker images, containers and volumes";
+    homepage = "https://github.com/ajayd-san/gomanagedocker";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ genga898 ];
+    mainProgram = "gomanagedocker";
+  };
+}
