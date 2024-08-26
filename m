From: "Jacob Wang" <jatcwang@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] instant-scala: init at 0.1.0
Date: Mon, 26 Aug 2024 11:43:49 +0000
Message-ID: <337451.patch.914c72c5e850@nixpkgs.nixlore.dev>
In-Reply-To: <337451@nixpkgs.nixlore.dev>
References: <337451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337451/commits/914c72c5e85074438971bdfbadb79dc06661957b
X-GitHub-Login: jatcwang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/instant-scala/package.nix | 35 +++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/in/instant-scala/package.nix

diff --git a/pkgs/by-name/in/instant-scala/package.nix b/pkgs/by-name/in/instant-scala/package.nix
new file mode 100644
index 000000000000..a21f84f10e8a
--- /dev/null
+++ b/pkgs/by-name/in/instant-scala/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  scala-cli,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "instant-scala";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "jatcwang";
+    repo = "instant-scala";
+    rev = "refs/tags/v${finalAttrs.version}";
+    sha256 = "jqSvKTL8NzqjwqDj/+55YWecx2bnzuArP8RdfH5q/1U=";
+  };
+
+  buildInputs = [
+    scala-cli
+  ];
+
+  installPhase = ''
+    install -Dm755 instant-scala $out/bin/instant-scala
+  '';
+
+  meta = {
+    description = "Write Scala scripts that starts instantly using scala-cli and GraalVM";
+    homepage = "https://github.com/jatcwang/instant-scala";
+    changelog = "https://github.com/jatcwang/instant-scala/releases/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ jatcwang ];
+    mainProgram = "instant-scala";
+  };
+})
