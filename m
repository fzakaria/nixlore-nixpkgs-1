From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nping-rs: init at 0.2.0-beta.2
Date: Wed, 01 Jan 2025 12:50:19 +0000
Message-ID: <369943.patch.a4bf8b2515b8@nixpkgs.nixlore.dev>
In-Reply-To: <369943@nixpkgs.nixlore.dev>
References: <369943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369943/commits/a4bf8b2515b8f5523d319b29abfe11802d67ae9e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ping tool with real-time bata and visualizations

https://github.com/hanshuaikang/Nping
---
 pkgs/by-name/np/nping-rs/package.nix | 33 ++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/np/nping-rs/package.nix

diff --git a/pkgs/by-name/np/nping-rs/package.nix b/pkgs/by-name/np/nping-rs/package.nix
new file mode 100644
index 000000000000..fa22cbb2e822
--- /dev/null
+++ b/pkgs/by-name/np/nping-rs/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "nping-rs";
+  version = "0.2.0-beta.2";
+
+  src = fetchFromGitHub {
+    owner = "hanshuaikang";
+    repo = "Nping";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-sXCADiwaKW1bi4lInRcMeOHDLo4ikLKk6ujATPL2OWU=";
+  };
+
+  cargoHash = "sha256-cUfEUK3VNvbd/JFsmY9mnhjLygHPTLn1CaBQe9F/X3U=";
+
+  postInstall = ''
+    # Avoid name clash
+    mv $out/bin/nping $out/bin/nping-rs
+  '';
+
+  meta = {
+    description = "Ping tool with real-time bata and visualizations";
+    homepage = "https://github.com/hanshuaikang/Nping";
+    changelog = "https://github.com/hanshuaikang/Nping/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "nping-rs";
+  };
+}
