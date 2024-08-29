From: "commiterate" <111539270+commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nesting: init at 0.3.0
Date: Thu, 29 Aug 2024 23:57:34 +0000
Message-ID: <338281.patch.321281bb0c94@nixpkgs.nixlore.dev>
In-Reply-To: <338281@nixpkgs.nixlore.dev>
References: <338281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338281/commits/321281bb0c94008ae351aca2a2ea5ac1d0f7b428
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nesting/package.nix | 60 +++++++++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/ne/nesting/package.nix

diff --git a/pkgs/by-name/ne/nesting/package.nix b/pkgs/by-name/ne/nesting/package.nix
new file mode 100644
index 000000000000..1fbc3af9007b
--- /dev/null
+++ b/pkgs/by-name/ne/nesting/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenv,
+  # Need macOS 15+ for nested virtualization.
+  apple-sdk_15,
+  buildGoModule,
+  fetchFromGitLab,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGoModule rec {
+  pname = "nesting";
+  version = "0.3.0";
+
+  src = fetchFromGitLab {
+    group = "gitlab-org";
+    owner = "fleeting";
+    repo = "nesting";
+    tag = "v${version}";
+    hash = "sha256-ejoLld1TmwaqTlSyuzyEVEqLyEehu6g7yc0H0Cvkqp4=";
+  };
+
+  vendorHash = "sha256-CyXlK/0VWMFlwSfisoaNCRdknasp8faN/K/zdyRhAQQ=";
+
+  subPackages = [ "cmd/nesting" ];
+
+  # See https://gitlab.com/gitlab-org/fleeting/nesting/-/blob/v0.3.0/Makefile?ref_type=tags#L22-24.
+  #
+  # Needed for "nesting version" to not show "dev".
+  ldflags = [
+    "-X gitlab.com/gitlab-org/fleeting/nesting.NAME=nesting"
+    "-X gitlab.com/gitlab-org/fleeting/nesting.VERSION=v${version}"
+    "-X gitlab.com/gitlab-org/fleeting/nesting.REVISION=${src.rev}"
+  ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_15 ];
+
+  doInstallCheck = true;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  versionCheckProgramArg = "version";
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Basic and opinionated daemon that sits in front of virtualization platforms";
+    homepage = "https://gitlab.com/gitlab-org/fleeting/nesting";
+    license = lib.licenses.mit;
+    mainProgram = "nesting";
+    maintainers = with lib.maintainers; [ commiterate ];
+    badPlatforms = [
+      # Only supports AArch64 for Darwin.
+      "x86_64-darwin"
+    ];
+  };
+}
