From: "Mahyar Mirrashed" <mah.mirr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jdd: init at 0.2.0
Date: Tue, 01 Jul 2025 08:32:56 +0000
Message-ID: <421426.patch.8826acf8157a@nixpkgs.nixlore.dev>
In-Reply-To: <421426@nixpkgs.nixlore.dev>
References: <421426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421426/commits/8826acf8157a13e94a3002fa75c1e4156f3b5237
X-GitHub-Login: mahyarmirrashed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jd/jdd/package.nix | 40 +++++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/jd/jdd/package.nix

diff --git a/pkgs/by-name/jd/jdd/package.nix b/pkgs/by-name/jd/jdd/package.nix
new file mode 100644
index 000000000000..7c90fc3669b2
--- /dev/null
+++ b/pkgs/by-name/jd/jdd/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: rec {
+  pname = "jdd";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "mahyarmirrashed";
+    repo = "jdd";
+    tag = "v${version}";
+    hash = "sha256-uyccIqQL3uZaq0t/tEZbSf67Hr6KxcGCljE33GTs/fI=";
+  };
+
+  vendorHash = "sha256-MBj2z+C9wMPhLMf5pA8RCycLK+cqsaGlYF8t7rGk+jU=";
+
+  subPackages = [ "cmd/daemon" ];
+
+  ldflags = [ "-X=main.version=${version}" ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  postInstall = ''
+    install -Dm755 $out/bin/daemon $out/bin/jdd
+  '';
+
+  meta = {
+    description = "Johnny Decimal daemon for automatically organizing files into the correct drawer using their filename";
+    homepage = "https://github.com/mahyarmirrashed/jdd";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mahyarmirrashed ];
+    mainProgram = "jdd";
+  };
+})
