From: "LilleAila" <olai.solsvik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sway-scratch: init at 0.2.1
Date: Fri, 19 Jul 2024 11:47:23 +0000
Message-ID: <328416.patch.9ba89a14d9ef@nixpkgs.nixlore.dev>
In-Reply-To: <328416@nixpkgs.nixlore.dev>
References: <328416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328416/commits/9ba89a14d9ef50588779b133cc19da83b6753ca7
X-GitHub-Login: LilleAila
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/sway-scratch/package.nix | 31 ++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/sw/sway-scratch/package.nix

diff --git a/pkgs/by-name/sw/sway-scratch/package.nix b/pkgs/by-name/sw/sway-scratch/package.nix
new file mode 100644
index 000000000000..210a08de811e
--- /dev/null
+++ b/pkgs/by-name/sw/sway-scratch/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "sway-scratch";
+  version = "0.2.1";
+
+  src = fetchFromGitHub {
+    owner = "aokellermann";
+    repo = "sway-scratch";
+    rev = "v${version}";
+    hash = "sha256-1N/33XtkEWamgQYNDyZgSSaaGD+2HtbseEpQgrAz3CU=";
+  };
+
+  cargoHash = "sha256-Z+ls6OCrDkmfxRTD+DOQhr7p183RRhXaXm8a/mWBixw=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    description = "Automatically starting named scratchpads for sway";
+    homepage = "https://github.com/aokellermann/sway-scratch";
+    license = licenses.mit;
+    maintainers = with maintainers; [ LilleAila ];
+    mainProgram = "sway-scratch";
+    platforms = lib.platforms.linux;
+  };
+}
