From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] chhoto-url: init at 6.2.8
Date: Sat, 12 Jul 2025 15:47:12 +0000
Message-ID: <424630.patch.396614dd55e8@nixpkgs.nixlore.dev>
In-Reply-To: <424630@nixpkgs.nixlore.dev>
References: <424630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424630/commits/396614dd55e86fe0dd57507e728c6c313858f233
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chhoto-url/package.nix | 43 ++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/ch/chhoto-url/package.nix

diff --git a/pkgs/by-name/ch/chhoto-url/package.nix b/pkgs/by-name/ch/chhoto-url/package.nix
new file mode 100644
index 000000000000..73de105cf5cc
--- /dev/null
+++ b/pkgs/by-name/ch/chhoto-url/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "chhoto-url";
+  version = "6.2.8";
+
+  src = fetchFromGitHub {
+    owner = "SinTan1729";
+    repo = "chhoto-url";
+    tag = finalAttrs.version;
+    hash = "sha256-aWiLfhNbtjsM7fEqoNIKsU12/3b8ORTpZ/4jyqSLmdM=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/actix";
+
+  postPatch = ''
+    substituteInPlace src/{main.rs,services.rs} \
+      --replace-fail "./resources/" "${placeholder "out"}/share/chhoto-url/resources/"
+  '';
+
+  cargoHash = "sha256-rKNGUl1TI21SOBwTuv/TGl46S8FVjCWunJwP5PLdx6g=";
+
+  postInstall = ''
+    mkdir -p $out/share/chhoto-url
+    cp -r ${finalAttrs.src}/resources $out/share/chhoto-url/resources
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Simple, blazingly fast, selfhosted URL shortener with no unnecessary features";
+    homepage = "https://github.com/SinTan1729/chhoto-url";
+    changelog = "https://github.com/SinTan1729/chhoto-url/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ defelo ];
+    mainProgram = "chhoto-url";
+  };
+})
