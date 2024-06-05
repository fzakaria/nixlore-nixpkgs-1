From: "Sean Murphy" <sean@gopaddy.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] commitizen-go: init at 1.0.3
Date: Wed, 05 Jun 2024 12:57:24 +0000
Message-ID: <317444.patch.3b744c958615@nixpkgs.nixlore.dev>
In-Reply-To: <317444@nixpkgs.nixlore.dev>
References: <317444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317444/commits/3b744c95861509bcb4f2a892e34039ce334c6d11
X-GitHub-Login: seanrmurphy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 pkgs/by-name/co/commitizen-go/package.nix | 39 +++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/co/commitizen-go/package.nix

diff --git a/pkgs/by-name/co/commitizen-go/package.nix b/pkgs/by-name/co/commitizen-go/package.nix
new file mode 100644
index 000000000000..e6936ed3f04a
--- /dev/null
+++ b/pkgs/by-name/co/commitizen-go/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "commitizen-go";
+  version = "1.0.3";
+
+  # we can't obtain the commit hash when using fetchFromGithub
+  commit_revision = "unspecified (nix build)";
+
+  src = fetchFromGitHub {
+    owner = "lintingzhen";
+    repo = "commitizen-go";
+    rev = "v${version}";
+    hash = "sha256-pAWdIQ3icXEv79s+sUVhQclsNcZg+PTZZ6I6JPo7pNg=";
+  };
+
+  vendorHash = "sha256-TbrgKE7P3c0gkqJPDkbchWTPkOuTaTAWd8wDcpffcCc=";
+
+  subPackages = [ "." ];
+
+  CGO_ENABLED = 0;
+
+  ldflags = [
+    "-X 'github.com/lintingzhen/commitizen-go/cmd.revision=${commit_revision}'"
+    "-X 'github.com/lintingzhen/commitizen-go/cmd.version=${version}'"
+  ];
+
+  meta = with lib; {
+    description = "Command line utility to standardize git commit messages, golang version";
+    homepage = "https://github.com/lintingzhen/commitizen-go";
+    license = licenses.mit;
+    maintainers = with maintainers; [ seanrmurphy ];
+    mainProgram = "commitizen-go";
+  };
+}
