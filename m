From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ramalama: init at 0.11.3
Date: Sat, 10 May 2025 16:57:31 +0000
Message-ID: <405945.patch.bb1101507aae@nixpkgs.nixlore.dev>
In-Reply-To: <405945@nixpkgs.nixlore.dev>
References: <405945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405945/commits/bb1101507aaefdd8eff56a361e92e492d308aa72
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes: #383398

Signed-off-by: Ihar Hrachyshka <ihar.hrachyshka@gmail.com>
---
 pkgs/by-name/ra/ramalama/package.nix | 76 ++++++++++++++++++++++++++++
 1 file changed, 76 insertions(+)
 create mode 100644 pkgs/by-name/ra/ramalama/package.nix

diff --git a/pkgs/by-name/ra/ramalama/package.nix b/pkgs/by-name/ra/ramalama/package.nix
new file mode 100644
index 000000000000..e064d7824700
--- /dev/null
+++ b/pkgs/by-name/ra/ramalama/package.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+  go-md2man,
+
+  podman,
+  withPodman ? true,
+
+  # passthru
+  ramalama,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "ramalama";
+  version = "0.11.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "containers";
+    repo = "ramalama";
+    tag = "v${version}";
+    hash = "sha256-dvNFSPPdMnxgwGK2rVSsyaYwvz0wHutqjLFhsCps80A=";
+  };
+
+  build-system = with python3.pkgs; [
+    setuptools
+    wheel
+  ];
+
+  dependencies = [
+    python3.pkgs.argcomplete
+  ];
+
+  nativeBuildInputs = [
+    go-md2man
+  ];
+
+  preBuild = ''
+    make docs
+  '';
+
+  postInstall = lib.optionalString withPodman ''
+    wrapProgram $out/bin/ramalama \
+      --prefix PATH : ${lib.makeBinPath [ podman ]}
+  '';
+
+  pythonImportsCheck = [
+    "ramalama"
+  ];
+
+  nativeCheckInputs = [
+    python3.pkgs.pytestCheckHook
+  ];
+
+  passthru = {
+    tests = {
+      withoutPodman = ramalama.override {
+        withPodman = false;
+      };
+    };
+  };
+
+  meta = {
+    description = "Serving AI models locally using familiar container workflows";
+    longDescription = ''
+      Ramalama is an open-source developer tool that simplifies the local
+      serving of AI models from any source and facilitates their use for
+      inference in production, all through the familiar language of containers
+    '';
+    homepage = "https://ramalama.ai/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ booxter ];
+    mainProgram = "ramalama";
+  };
+}
