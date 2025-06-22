From: "ralf" <RalfKagelmann@aol.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kardolus-chatgpt-cli: init at 1.8.4
Date: Sun, 22 Jun 2025 12:11:42 +0000
Message-ID: <418977.patch.48742217e289@nixpkgs.nixlore.dev>
In-Reply-To: <418977@nixpkgs.nixlore.dev>
References: <418977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418977/commits/48742217e289f668910563f35ab7a8ee3f05c7f8
X-GitHub-Login: RalleKa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ka/kardolus-chatgpt-cli/package.nix       | 48 +++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/ka/kardolus-chatgpt-cli/package.nix

diff --git a/pkgs/by-name/ka/kardolus-chatgpt-cli/package.nix b/pkgs/by-name/ka/kardolus-chatgpt-cli/package.nix
new file mode 100644
index 000000000000..0d3a26965770
--- /dev/null
+++ b/pkgs/by-name/ka/kardolus-chatgpt-cli/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  makeWrapper,
+}:
+
+buildGoModule (finalAttrs: {
+  # "chatgpt-cli" is taken by another package with the same upsteam name.
+  # To keep "pname" and "package attribute name" identical, the owners name (kardolus) gets prefixed as identifier.
+  pname = "kardolus-chatgpt-cli";
+  version = "1.8.4";
+
+  src = fetchFromGitHub {
+    owner = "kardolus";
+    repo = "chatgpt-cli";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-vr61SrIYun6KUB9u+ZtUmdGO/ks2aQnAMAQ0g6QPaho=";
+  };
+
+  vendorHash = null;
+  # The tests of kardolus/chatgpt-cli require an OpenAI API Key to be present in the environment,
+  # (e.g. https://github.com/kardolus/chatgpt-cli/blob/v1.8.4/test/contract/contract_test.go#L35)
+  # which will not be the case in the pipeline.
+  # Therefore, tests must be skipped.
+  doCheck = false;
+
+  nativeBuildInputs = [ makeWrapper ];
+  postFixup = ''
+    wrapProgram $out/bin/chatgpt \
+      --run "mkdir -p ~/.chatgpt-cli" \
+      --set-default CHATGPT_CLI_HISTORY_DIR ~/.chatgpt-cli
+  '';
+
+  meta = {
+    description = "Command-line interface for ChatGPT";
+    longDescription = ''
+      ChatGPT CLI is a versatile tool for interacting with LLMs through OpenAI, Azure, and other popular providers like Perplexity AI and Llama.
+      It supports prompt files, history tracking, and live data injection via MCP (Model Context Protocol),
+      making it ideal for both casual users and developers seeking a powerful, customizable GPT experience.
+    '';
+    homepage = "https://github.com/kardolus/chatgpt-cli";
+    platforms = lib.platforms.unix;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ralleka ];
+    mainProgram = "chatgpt";
+  };
+})
