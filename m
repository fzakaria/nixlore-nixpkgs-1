From: "Matt Christ" <matt@christ.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] plandex-server: init at 0.8.4
Date: Tue, 16 Apr 2024 22:02:36 +0000
Message-ID: <304645.patch.18568047a1ea@nixpkgs.nixlore.dev>
In-Reply-To: <304645@nixpkgs.nixlore.dev>
References: <304645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304645/commits/18568047a1ea6dd26eabdbeda9da104a5b13341a
X-GitHub-Login: mattchrist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plandex-server/package.nix | 51 ++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/pl/plandex-server/package.nix

diff --git a/pkgs/by-name/pl/plandex-server/package.nix b/pkgs/by-name/pl/plandex-server/package.nix
new file mode 100644
index 000000000000..16a99f7ea0ae
--- /dev/null
+++ b/pkgs/by-name/pl/plandex-server/package.nix
@@ -0,0 +1,51 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, runCommand
+, git
+, nix-update-script
+,
+}:
+buildGoModule rec {
+  pname = "plandex";
+  version = "0.8.4";
+  hash = "sha256-k9SwH+oYAd9Zr5cq0HKv5Up5j+9WiSofnKUDkBsdMWk=";
+
+  src = fetchFromGitHub {
+    owner = "plandex-ai";
+    repo = "plandex";
+    rev = "refs/tags/server/v${version}";
+    hash = hash;
+  };
+  sourceRoot = "source/app/server";
+
+  vendorHash = "sha256-JYL/NLp4ucyqPPfE45P+QQsQKSsRqkv1T13IMQYA2MY=";
+
+  nativeCheckInputs = [
+    git
+  ];
+
+  postPatch = ''
+    substituteInPlace db/db.go \
+      --replace "file://migrations" "file://${placeholder "out"}/share/plandex/migrations"
+  '';
+
+  postInstall = ''
+    mkdir -p $out/share/plandex
+    cp -a $src/app/server/migrations $out/share/plandex/
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    description = "An open source, terminal-based AI coding engine for complex tasks.";
+    changelog = "https://github.com/plandex-ai/plandex/releases/tag/server/v${version}";
+    homepage = "https://plandex.ai/";
+    platforms = platforms.linux ++ platforms.darwin;
+    license = licenses.agpl3Only;
+    maintainers = with maintainers; [
+      mattchrist
+    ];
+    mainProgram = "plandex-server";
+  };
+}
