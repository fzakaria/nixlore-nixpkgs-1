From: "Evan Hatch" <44220750+evanlhatch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] markitdown: init at 0.1.1
Date: Sun, 04 May 2025 22:52:59 +0000
Message-ID: <404236.patch.493ae6b5a90d@nixpkgs.nixlore.dev>
In-Reply-To: <404236@nixpkgs.nixlore.dev>
References: <404236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404236/commits/493ae6b5a90de3b30df7225988ae5b20fd2492f5
X-GitHub-Login: evanlhatch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/markitdown/default.nix | 73 ++++++++++++++++++++++++++
 1 file changed, 73 insertions(+)
 create mode 100644 pkgs/tools/text/markitdown/default.nix

diff --git a/pkgs/tools/text/markitdown/default.nix b/pkgs/tools/text/markitdown/default.nix
new file mode 100644
index 000000000000..85a24506b4d1
--- /dev/null
+++ b/pkgs/tools/text/markitdown/default.nix
@@ -0,0 +1,73 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, python3
+, buildPythonApplication
+, magika
+, ffmpeg ? null
+}:
+
+buildPythonApplication rec {
+  pname = "markitdown";
+  version = "0.1.1";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "microsoft";
+    repo = "markitdown";
+    rev = "c1f9a323ee43782ab014032ce8731f5de6eb87ed";  # v0.1.1
+    hash = "sha256-siXam2a+ryyLBbciQgjd9k6zC8r46LbzjPMoc1dG0wk=";
+  };
+
+  sourceRoot = "${src.name}/packages/markitdown";
+
+  nativeBuildInputs = with python3.pkgs; [
+    hatchling
+  ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    # Core dependencies
+    beautifulsoup4
+    requests
+    markdownify
+    charset-normalizer
+  ] ++ [
+    # Custom dependencies
+    magika
+
+    # Optional dependencies (all features)
+    python-pptx
+    mammoth
+    pandas
+    openpyxl
+    xlrd
+    lxml
+    pdfminer-six
+    olefile
+    pydub
+    speechrecognition
+    youtube-transcript-api
+    azure-ai-documentintelligence
+    azure-identity
+  ];
+
+  # Add ffmpeg for audio transcription if provided
+  buildInputs = lib.optionals (ffmpeg != null) [
+    ffmpeg
+  ];
+
+  # Make sure ffmpeg is in the PATH for pydub
+  makeWrapperArgs = lib.optionals (ffmpeg != null) [
+    "--prefix PATH : ${lib.makeBinPath [ ffmpeg ]}"
+  ];
+
+  pythonImportsCheck = [ "markitdown" ];
+
+  meta = with lib; {
+    description = "Lightweight Python utility for converting various files to Markdown";
+    homepage = "https://github.com/microsoft/markitdown";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ];  # Add your GitHub username here when submitting to nixpkgs
+    platforms = platforms.unix;
+  };
+}
\ No newline at end of file
