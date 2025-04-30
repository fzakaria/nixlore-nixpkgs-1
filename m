From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] espansoPlugins.llm-prompts: init at 0.1.0
Date: Wed, 30 Apr 2025 21:20:08 +0000
Message-ID: <403156.patch.2d93e9b7df13@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/2d93e9b7df135429a479149ee7c689bec08ceb6a
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../espanso/plugins/llm-prompts/default.nix   | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/llm-prompts/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/llm-prompts/default.nix b/pkgs/by-name/es/espanso/plugins/llm-prompts/default.nix
new file mode 100644
index 000000000000..6c5970407e44
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/llm-prompts/default.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+}:
+mkEspansoPlugin {
+  pname = "llm-prompts";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "espanso";
+    repo = "hub";
+    rev = "d62bde95fc6f6cf90d4c23ee243922037c053def";
+    hash = "sha256-1cPtknrIi+9uTQt0pMaOBnY3C1GAGXPAA4fIgBh5Wgs=";
+  };
+
+  meta = {
+    description = "A package with helpful prompts for AI Chat and LLMs like ChatGPT, Gemini, Claude, ...";
+    homepage = "https://github.com/mmarschall/prompt-expander";
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+}
