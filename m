From: "Zoe Roux" <zoe.roux@zoriya.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] csharpier: init at 0.27.0
Date: Fri, 08 Dec 2023 01:14:00 +0000
Message-ID: <272806.patch.8f18726e976b@nixpkgs.nixlore.dev>
In-Reply-To: <272806@nixpkgs.nixlore.dev>
References: <272806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272806/commits/8f18726e976b0a32b1de8220c2d5b0ddca5f84df
X-GitHub-Login: zoriya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cs/csharpier/package.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)
 create mode 100644 pkgs/by-name/cs/csharpier/package.nix

diff --git a/pkgs/by-name/cs/csharpier/package.nix b/pkgs/by-name/cs/csharpier/package.nix
new file mode 100644
index 000000000000..bc684dfcce79
--- /dev/null
+++ b/pkgs/by-name/cs/csharpier/package.nix
@@ -0,0 +1,18 @@
+{ buildDotnetGlobalTool, lib }:
+
+buildDotnetGlobalTool {
+  pname = "csharpier";
+  version = "0.27.0";
+  executables = "dotnet-csharpier";
+
+  nugetSha256 = "sha256-aI8sZoUXAA/bOn7ITMkBFXHeTVRm9O/qX+bWfOKwRDs=";
+
+  meta = with lib; {
+    description = "An opinionated code formatter for C#";
+    homepage = "https://csharpier.com/";
+    changelog = "https://github.com/belav/csharpier/blob/main/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ zoriya ];
+    mainProgram = "dotnet-csharpier";
+  };
+}
