From: "MikeHorn-git" <MikeHornProton@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker-explorer: init at 20241004
Date: Fri, 30 May 2025 17:56:06 +0000
Message-ID: <412430.patch.b95ebf614c2c@nixpkgs.nixlore.dev>
In-Reply-To: <412430@nixpkgs.nixlore.dev>
References: <412430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412430/commits/b95ebf614c2c088946e02a3257eeea7880913edc
X-GitHub-Login: MikeHorn-git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/docker-explorer/package.nix | 32 +++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/do/docker-explorer/package.nix

diff --git a/pkgs/by-name/do/docker-explorer/package.nix b/pkgs/by-name/do/docker-explorer/package.nix
new file mode 100644
index 000000000000..780d7fd5d31f
--- /dev/null
+++ b/pkgs/by-name/do/docker-explorer/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "docker-explorer";
+  version = "20241004";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "google";
+    repo = "docker-explorer";
+    tag = version;
+    hash = "sha256-QTzvq6/1LscY5uYKm2Sq+2uDgM8U7t79wedq5MqRKEU=";
+  };
+
+  build-system = [ python3.pkgs.setuptools ];
+
+  dependencies = [ python3.pkgs.requests ];
+
+  meta = {
+    description = "Forensicate offline docker acquisitions";
+    homepage = "https://github.com/google/docker-explorer";
+    changelog = "https://github.com/google/docker-explorer/releases/tag/${version}";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ mikehorn ];
+    mainProgram = "de.py";
+  };
+}
