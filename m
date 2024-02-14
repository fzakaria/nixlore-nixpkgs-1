From: "Patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tsnsrv: init at 0-unstable-2024-02-14
Date: Wed, 14 Feb 2024 23:43:10 +0000
Message-ID: <288906.patch.47b5c943ae2e@nixpkgs.nixlore.dev>
In-Reply-To: <288906@nixpkgs.nixlore.dev>
References: <288906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288906/commits/47b5c943ae2e03f9432a6634eb5a595bbebde0a3
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ts/tsnsrv/package.nix | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/ts/tsnsrv/package.nix

diff --git a/pkgs/by-name/ts/tsnsrv/package.nix b/pkgs/by-name/ts/tsnsrv/package.nix
new file mode 100644
index 000000000000..805cab834b8c
--- /dev/null
+++ b/pkgs/by-name/ts/tsnsrv/package.nix
@@ -0,0 +1,26 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+}:
+
+buildGoModule rec {
+  pname = "tsnsrv";
+  version = "0-unstable-2024-02-14";
+
+  src = fetchFromGitHub {
+    owner = "boinkor-net";
+    repo = "tsnsrv";
+    rev = "b07362e2e225a295c2544abffe25dda68133f06e";
+    hash = "sha256-JQ1pkasPrmw+2QhSw75520ZRq4PfnYDNK0XK5/+SG60=";
+  };
+
+  vendorHash = "sha256-CWqlotDOs2aJTwkR5AcngThehInH7QKxpj4gjnx5Ygs=";
+
+  meta = with lib; {
+    description = "A reverse proxy that exposes services on your tailnet";
+    homepage = "https://github.com/boinkor-net/tsnsrv";
+    license = licenses.mit;
+    maintainers = with maintainers; [ patka ];
+    mainProgram = "tsnsrv";
+  };
+}
