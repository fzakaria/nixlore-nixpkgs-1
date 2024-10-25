From: "Vincent Palmer" <shift@someone.section.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] go-dnscollector: init at 1.1.0
Date: Fri, 25 Oct 2024 15:02:30 +0000
Message-ID: <351194.patch.a5d0a7e39000@nixpkgs.nixlore.dev>
In-Reply-To: <351194@nixpkgs.nixlore.dev>
References: <351194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351194/commits/a5d0a7e39000e5ba85556d503af61eea8c95f74b
X-GitHub-Login: shift
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Vincent Palmer <shift@someone.section.me>
---
 pkgs/by-name/go/go-dnscollector/package.nix | 26 +++++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/go/go-dnscollector/package.nix

diff --git a/pkgs/by-name/go/go-dnscollector/package.nix b/pkgs/by-name/go/go-dnscollector/package.nix
new file mode 100644
index 000000000000..be6cda25e8cc
--- /dev/null
+++ b/pkgs/by-name/go/go-dnscollector/package.nix
@@ -0,0 +1,26 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "go-dnscollector";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "dmachard";
+    repo = "go-dnscollector";
+    rev = "v${version}";
+    sha256 = "sha256-+EE9miEm1sHxTHcQ+Zmnj5ljSisKtds9L+SLIvgIfb4="; # Replace with the actual SHA256 of the repo
+  };
+
+  # Set Go module dependencies
+  vendorHash = "sha256-Njv8EGPS45NpCs0+poBxVGWLHhH+mSZuI80kIpsijDQ=";
+  # Specify any subpackages if necessary
+  subPackages = [ "." ];
+
+  meta = with lib; {
+    description = "Ingesting, pipelining, and enhancing your DNS logs with usage indicators, security analysis, and additional metadata.";
+    homepage = "https://github.com/dmachard/go-dnscollector";
+    license = licenses.mit;
+    maintainers = with maintainers; [ shift ];
+  };
+}
+
