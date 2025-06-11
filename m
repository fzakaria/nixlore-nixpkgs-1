From: "bndlfm" <firefliesandlightningbugs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] added fish-ai.nix
Date: Wed, 11 Jun 2025 17:29:03 +0000
Message-ID: <415903.patch.d8c210d91fed@nixpkgs.nixlore.dev>
In-Reply-To: <415903@nixpkgs.nixlore.dev>
References: <415903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415903/commits/d8c210d91fed7bedd2ff1a2f63ceea1208030cc9
X-GitHub-Login: bndlfm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/fish-ai.nix | 48 ++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/shells/fish/plugins/fish-ai.nix

diff --git a/pkgs/shells/fish/plugins/fish-ai.nix b/pkgs/shells/fish/plugins/fish-ai.nix
new file mode 100644
index 000000000000..e24d80a7f742
--- /dev/null
+++ b/pkgs/shells/fish/plugins/fish-ai.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+  python3,
+}:
+
+buildFishPlugin rec {
+  pname = "fish-ai";
+  version = "1.8.0";
+
+  src = fetchFromGitHub {
+    owner = "Realiserad";
+    repo = pname;
+    rev = "v1.8.0";
+    sha256 = "";
+  };
+
+  postPatch = let
+    pyPlug= "./src/fish-ai";
+    fshFunc = "./functions";
+  in /*sh*/
+    ''
+      substituteInPlace ${fshFunc}/_fish_ai_autocomplete.fish \
+                        ${fshFunc}/_fish_ai_codify.fish \
+                        ${fshFunc}/_fish_ai_explain.fish \
+                        ${fshFunc}/_fish_ai_fix.fish \
+                        ${fshFunc}/fish_ai_switch_context.fish \
+                        --replace-fail "~/.fish-ai/bin" $out/bin
+    '';
+
+  #buildFishplugin will only move the .fish files, but bass also relies on python
+  postInstall = ''
+    cp -r src/fish-ai/* $out/bin
+  '';
+
+  nativeCheckInputs = [ python3 ];
+  checkPhase = ''
+    make test
+  '';
+
+  meta = with lib; {
+    description = " Supercharge your command line with LLMs and get shell scripting assistance in Fish. 💪";
+    homepage = "https://github.com/Realiserad/fish-ai";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ];
+  };
+}
