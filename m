From: "Unidealistic Raccoon" <me@ursuslotor.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] oxycards: init at unstable-2023-03-11
Date: Mon, 08 Jan 2024 19:40:27 +0000
Message-ID: <279663.patch.d2fb8cadf381@nixpkgs.nixlore.dev>
In-Reply-To: <279663@nixpkgs.nixlore.dev>
References: <279663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279663/commits/d2fb8cadf381dec9fda2cd48762b4a188e126d3f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/oxycards/package.nix | 29 ++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/ox/oxycards/package.nix

diff --git a/pkgs/by-name/ox/oxycards/package.nix b/pkgs/by-name/ox/oxycards/package.nix
new file mode 100644
index 000000000000..16207a6346aa
--- /dev/null
+++ b/pkgs/by-name/ox/oxycards/package.nix
@@ -0,0 +1,29 @@
+{ lib
+, rustPlatform
+, fetchFromGitHub
+, unstableGitUpdater
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "oxycards";
+  version = "unstable-2023-03-11";
+
+  src = fetchFromGitHub {
+    owner = "BrookJeynes";
+    repo = "oxycards";
+    rev = "aef415f17ee30b6af897121091912e190b70537d";
+    hash = "sha256-YNqNNW7sozuWppuRoM8dfx+HaIuLvqriq7V0KJJJkGI=";
+  };
+
+  cargoHash = "sha256-0mA5OAWL8pNP3riu2lBmmvMtYIBJH6eNX3Ibp5ikNj4=";
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = with lib; {
+    description = "Oxycards is a quiz card application built within the terminal";
+    homepage = "https://github.com/BrookJeynes/oxycards";
+    license = licenses.mit;
+    maintainers = with maintainers; [ unidealisticraccoon ];
+    mainProgram = "oxycards";
+  };
+}
