From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] container-diff: init at unstable-2023-10-16
Date: Tue, 23 Jan 2024 18:09:04 +0000
Message-ID: <283279.patch.be61c3b50728@nixpkgs.nixlore.dev>
In-Reply-To: <283279@nixpkgs.nixlore.dev>
References: <283279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283279/commits/be61c3b507286232df5c3468938320b00be2df83
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The release version is three years old and uses an obsolete Golang
version. Tests try to pull container images from the Internet, and so
fail in the sandbox.
---
 pkgs/by-name/co/container-diff/package.nix | 28 ++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/co/container-diff/package.nix

diff --git a/pkgs/by-name/co/container-diff/package.nix b/pkgs/by-name/co/container-diff/package.nix
new file mode 100644
index 000000000000..e2a68bc5026e
--- /dev/null
+++ b/pkgs/by-name/co/container-diff/package.nix
@@ -0,0 +1,28 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+}:
+
+buildGoModule rec {
+  pname = "container-diff";
+  version = "unstable-2023-10-16";
+
+  src = fetchFromGitHub {
+    owner = "GoogleContainerTools";
+    repo = pname;
+    rev = "5d449781a18f91cc501ce3ee1c02fd198ead9b66";
+    sha256 = "sha256-HjHcyPNDgzxxnlELh1tYhHwndgd9iJLlqFAbmFirT+I=";
+  };
+
+  vendorHash = "sha256-ix1EsRSDjWjbAN20j3wE8iPsU9W2dXVyTCqrVD8is5g=";
+
+  doCheck = false;
+
+  meta = {
+    homepage = "https://github.com/GoogleContainerTools/container-diff";
+    description = "A tool for analyzing and comparing container images";
+    license = lib.licenses.asl20;
+    mainProgram = "container-diff";
+    maintainers = with lib.maintainers; [ amarshall ];
+  };
+}
