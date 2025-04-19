From: "Reuben Gardos Reid" <5456207+ReubenJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] juliaup: init at v1.17.13
Date: Sat, 19 Apr 2025 07:26:56 +0000
Message-ID: <399988.patch.03fbcc26eda4@nixpkgs.nixlore.dev>
In-Reply-To: <399988@nixpkgs.nixlore.dev>
References: <399988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399988/commits/03fbcc26eda461193386a0807e483e9eed0b154f
X-GitHub-Login: ReubenJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/juliaup/package.nix | 32 +++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/ju/juliaup/package.nix

diff --git a/pkgs/by-name/ju/juliaup/package.nix b/pkgs/by-name/ju/juliaup/package.nix
new file mode 100644
index 000000000000..a86084612157
--- /dev/null
+++ b/pkgs/by-name/ju/juliaup/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "juliaup";
+  version = "1.17.13";
+
+  src = fetchFromGitHub {
+    owner = "JuliaLang";
+    repo = "juliaup";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-a1TNWvkEV5mb7Tuy8OqPrQoPwuhrjAzn2wP1vD+IhJo=";
+  };
+
+  cargoHash = "sha256-GMu3PVy647TMTg/AYSxkfgFqSvluH/sBSvwbPrNVKe0=";
+
+  checkFlags = [
+    # fail due to the filesystem being read-only
+    "--skip=command_gc"
+    "--skip=command_remove"
+  ];
+
+  meta = {
+    description = "Julia installer and version multiplexer";
+    homepage = "https://github.com/JuliaLang/juliaup";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ reubenj ];
+    mainProgram = "juliaup";
+  };
+})
