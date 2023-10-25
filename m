From: "jfvillablanca" <31008330+jfvillablanca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llm-ls: init at 0.4.0
Date: Wed, 25 Oct 2023 11:19:24 +0000
Message-ID: <263320.patch.ab1da4394286@nixpkgs.nixlore.dev>
In-Reply-To: <263320@nixpkgs.nixlore.dev>
References: <263320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263320/commits/ab1da43942868d28b5655d520177801a8f3191e4
X-GitHub-Login: jfvillablanca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ll/llm-ls/package.nix | 31 ++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/ll/llm-ls/package.nix

diff --git a/pkgs/by-name/ll/llm-ls/package.nix b/pkgs/by-name/ll/llm-ls/package.nix
new file mode 100644
index 000000000000..a29db52765a5
--- /dev/null
+++ b/pkgs/by-name/ll/llm-ls/package.nix
@@ -0,0 +1,31 @@
+{ lib
+, rustPlatform
+, fetchFromGitHub
+}:
+
+let
+  pname = "llm-ls";
+  version = "0.4.0";
+in
+rustPlatform.buildRustPackage {
+  inherit pname version;
+
+  src = fetchFromGitHub {
+    owner = "huggingface";
+    repo = "llm-ls";
+    rev = version;
+    sha256 = "sha256-aMoT/rH6o4dHCSiSI/btdKysFfIbHvV7R5dRHIOF/Qs=";
+  };
+
+  cargoHash = "sha256-Z6BO4kDtlIrVdDk1fiwyelpu1rj7e4cibgFZRsl1pfA=";
+
+  meta = with lib; {
+    description = "LSP server leveraging LLMs for code completion (and more?)";
+    homepage = "https://github.com/huggingface/llm-ls";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ jfvillablanca ];
+    platforms = platforms.all;
+    badPlatforms = platforms.darwin;
+    mainProgram = "llm-ls";
+  };
+}
