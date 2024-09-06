From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlab-ci-ls: init at 0.21.1
Date: Fri, 06 Sep 2024 13:02:21 +0000
Message-ID: <340083.patch.de655cb5d568@nixpkgs.nixlore.dev>
In-Reply-To: <340083@nixpkgs.nixlore.dev>
References: <340083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340083/commits/de655cb5d5686824ea0a11886b16b5b405e81c56
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Language Server that works together with yamlls[1] to provide
autocompletion for GitLab CI configurations.

[1] https://github.com/redhat-developer/yaml-language-server
---
 pkgs/by-name/gi/gitlab-ci-ls/package.nix | 38 ++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/gi/gitlab-ci-ls/package.nix

diff --git a/pkgs/by-name/gi/gitlab-ci-ls/package.nix b/pkgs/by-name/gi/gitlab-ci-ls/package.nix
new file mode 100644
index 000000000000..98c7c3949924
--- /dev/null
+++ b/pkgs/by-name/gi/gitlab-ci-ls/package.nix
@@ -0,0 +1,38 @@
+{
+  rustPlatform,
+  lib,
+  fetchFromGitHub,
+  darwin,
+  openssl,
+  pkg-config,
+  stdenv,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "gitlab-ci-ls";
+  version = "0.21.1";
+  src = fetchFromGitHub {
+    owner = "alesbrelih";
+    repo = "gitlab-ci-ls";
+    rev = "${version}";
+    hash = "sha256-0aVwI+E/UmYDSQDArQZsaNc0jDXXOG/zDr/5o0I1aLw=";
+  };
+
+  cargoHash = "sha256-rZXIc9O+pIdR/M8kV7judiHTCwnKcX+7P1LWEqZLeD8=";
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs =
+    [ openssl ]
+    ++ lib.optionals stdenv.isDarwin [
+      darwin.apple_sdk.frameworks.SystemConfiguration
+    ];
+
+  meta = with lib; {
+    homepage = "https://github.com/alesbrelih/gitlab-ci-ls";
+    description = "GitLab CI Language Server (gitlab-ci-ls)";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ma27 ];
+    platforms = platforms.unix;
+    mainProgram = "gitlab-ci-ls";
+  };
+}
