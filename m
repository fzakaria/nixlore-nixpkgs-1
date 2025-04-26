From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dcd: init at 0.15.2
Date: Sat, 26 Apr 2025 16:31:52 +0000
Message-ID: <402071.patch.f6368ee495f3@nixpkgs.nixlore.dev>
In-Reply-To: <402071@nixpkgs.nixlore.dev>
References: <402071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402071/commits/f6368ee495f3db6c43aea76fbbb6eb8379d24432
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dc/dcd/dub-lock.json | 24 ++++++++++++++++
 pkgs/by-name/dc/dcd/package.nix   | 46 +++++++++++++++++++++++++++++++
 2 files changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/dc/dcd/dub-lock.json
 create mode 100644 pkgs/by-name/dc/dcd/package.nix

diff --git a/pkgs/by-name/dc/dcd/dub-lock.json b/pkgs/by-name/dc/dcd/dub-lock.json
new file mode 100644
index 000000000000..dd79ddeff169
--- /dev/null
+++ b/pkgs/by-name/dc/dcd/dub-lock.json
@@ -0,0 +1,24 @@
+{
+  "dependencies": {
+    "dsymbol": {
+      "version": "0.14.1",
+      "sha256": "0vh65w6v7am2krc8fhj2snsh7dzqjvfkccvwynsgfbwp9fdxcldq"
+    },
+    "emsi_containers": {
+      "version": "0.9.0",
+      "sha256": "1viz1fjh6jhfvl0d25bb1q7aclm1hrs0d7hhcx1d9c0gg5k6lcpm"
+    },
+    "libdparse": {
+      "version": "0.21.1",
+      "sha256": "0i1lsp9k45pqkksg47ivpj85wb4waz2cfz43hsip7a136pxzaqq0"
+    },
+    "msgpack-d": {
+      "version": "1.0.4",
+      "sha256": "1y2iihxsxpgbwns6r2b4xvw82szakgnv1i61y4d3i6qsakxm7yid"
+    },
+    "stdx-allocator": {
+      "version": "2.77.5",
+      "sha256": "1g8382wr49sjyar0jay8j7y2if7h1i87dhapkgxphnizp24d7kaj"
+    }
+  }
+}
diff --git a/pkgs/by-name/dc/dcd/package.nix b/pkgs/by-name/dc/dcd/package.nix
new file mode 100644
index 000000000000..4f98261c4c60
--- /dev/null
+++ b/pkgs/by-name/dc/dcd/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildDubPackage,
+}:
+
+buildDubPackage rec {
+  pname = "dcd";
+  version = "0.15.2";
+
+  src = fetchFromGitHub {
+    owner = "dlang-community";
+    repo = "DCD";
+    tag = "v${version}";
+    hash = "sha256-dJ4Ql3P9kPQhQ3ZrNcTAEB5JHSslYn2BN8uqq6vGetY=";
+  };
+
+  dubLock = ./dub-lock.json;
+
+  buildPhase = ''
+    runHook preBuild
+
+    dub build --build=release --config=server
+    dub build --build=release --config=client
+
+    runHook postBuild
+  '';
+
+  doCheck = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 bin/dcd-{client,server} -t "$out/bin"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Auto-complete program for the D programming language";
+    homepage = "https://github.com/dlang-community/DCD";
+    changelog = "https://github.com/dlang-community/DCD/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ tomasajt ];
+  };
+}
