From: "pilz0" <marie0@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kubectl-ai: init at v0.0.9
Date: Sat, 17 May 2025 15:53:47 +0000
Message-ID: <408030.patch.efcebff826d9@nixpkgs.nixlore.dev>
In-Reply-To: <408030@nixpkgs.nixlore.dev>
References: <408030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408030/commits/efcebff826d96ceae11c4132d493a53628a8ed9a
X-GitHub-Login: pilz0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubectl-ai/package.nix | 43 ++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/ku/kubectl-ai/package.nix

diff --git a/pkgs/by-name/ku/kubectl-ai/package.nix b/pkgs/by-name/ku/kubectl-ai/package.nix
new file mode 100644
index 000000000000..0545b0caa33d
--- /dev/null
+++ b/pkgs/by-name/ku/kubectl-ai/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "kubectl-ai";
+  version = "0.0.9";
+
+  src = fetchFromGitHub {
+    owner = "GoogleCloudPlatform";
+    repo = "kubectl-ai";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-zsqHRXUyRguDbY3yPCWJ9KLzF6VR/y7juzI9uaVPSAE=";
+  };
+
+  vendorHash = "sha256-VpTAq9rXDPBOdaZIXm7h4AP1YFOk7HzLiUxYaCOP/w8=";
+
+  # Build the main command
+  subPackages = [ "cmd" ];
+
+  postInstall = ''
+    mv $out/bin/{cmd,kubectl-ai}
+  '';
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  # Disable the automatic subpackage detection
+  doCheck = false;
+
+  meta = {
+    description = "AI powered Kubernetes Assistant";
+    homepage = "https://github.com/GoogleCloudPlatform/kubectl-ai";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ pilz ];
+    mainProgram = "kubectl-ai";
+  };
+})
