From: "IldenH" <IldenH.1@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] playit-agent: init at 0.15.13
Date: Wed, 31 Jul 2024 13:59:52 +0000
Message-ID: <331298.patch.11d10a013856@nixpkgs.nixlore.dev>
In-Reply-To: <331298@nixpkgs.nixlore.dev>
References: <331298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331298/commits/11d10a013856fdc750d959215e53410e1a30cc1e
X-GitHub-Login: IldenH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/playit-agent/package.nix | 35 ++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/pl/playit-agent/package.nix

diff --git a/pkgs/by-name/pl/playit-agent/package.nix b/pkgs/by-name/pl/playit-agent/package.nix
new file mode 100644
index 000000000000..7527cd8647a9
--- /dev/null
+++ b/pkgs/by-name/pl/playit-agent/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "playit-agent";
+  version = "0.15.13";
+
+  src = fetchFromGitHub {
+    owner = "playit-cloud";
+    repo = "playit-agent";
+    rev = "v${version}";
+    hash = "sha256-RRN0KAgFVXQGU6LdNWClBFlqO+Nl4SMNXDWfV0lOhAE=";
+  };
+
+  cargoHash = "sha256-OholCFCRFjoSZ3bW4sCztbqEW6BX6vaVlDAcK4o7ZWs=";
+
+  # tests connect to a server
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Global proxy that allows anyone to host a server without port forwarding";
+    homepage = "https://github.com/playit-cloud/playit-agent";
+    changelog = "https://github.com/playit-cloud/playit-agent/releases/tag/${src.rev}";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ IldenH ];
+    mainProgram = "playit-agent";
+    platforms = lib.platforms.linux;
+  };
+}
