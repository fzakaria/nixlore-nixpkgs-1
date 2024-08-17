From: "alexanderjkslfj" <117545308+alexanderjkslfj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] luminous-ttv: init at 0.5.7
Date: Sat, 17 Aug 2024 23:05:12 +0000
Message-ID: <335481.patch.a9fb62f1e3f5@nixpkgs.nixlore.dev>
In-Reply-To: <335481@nixpkgs.nixlore.dev>
References: <335481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335481/commits/a9fb62f1e3f582fc2118670bd9dc45281ba5d6b7
X-GitHub-Login: alexanderjkslfj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/luminous-ttv/package.nix | 32 ++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/lu/luminous-ttv/package.nix

diff --git a/pkgs/by-name/lu/luminous-ttv/package.nix b/pkgs/by-name/lu/luminous-ttv/package.nix
new file mode 100644
index 000000000000..0dd3d97c0aba
--- /dev/null
+++ b/pkgs/by-name/lu/luminous-ttv/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "luminous-ttv";
+  version = "0.5.7";
+
+  src = fetchFromGitHub {
+    owner = "AlyoshaVasilieva";
+    repo = "luminous-ttv";
+    rev = "v${version}";
+    hash = "sha256-uaq5uiSp4lci27BxtqjdtUeiJvXhWo25lfFE+dQys6Y=";
+  };
+
+  cargoHash = "sha256-jbtHxarRQ8gpCBc/HZWSnkzMrlMMltpknUBV1SGVq/I=";
+
+  meta = {
+    description = "Rust server to retrieve and relay a playlist for Twitch livestreams/VODs";
+    homepage = "https://github.com/AlyoshaVasilieva/luminous-ttv";
+    downloadPage = "https://github.com/AlyoshaVasilieva/luminous-ttv/releases/latest";
+    changelog = "https://github.com/AlyoshaVasilieva/luminous-ttv/releases/tag/v${version}";
+    license = with lib.licenses; [
+      gpl3Only
+      mit
+    ];
+    mainProgram = "luminous-ttv";
+    maintainers = with lib.maintainers; [ alex ];
+  };
+}
