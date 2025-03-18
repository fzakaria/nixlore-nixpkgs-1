From: "heisfer" <heisfer@refract.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-grip: init at 0.5.6
Date: Tue, 18 Mar 2025 08:58:03 +0000
Message-ID: <390893.patch.01cee7e80ec9@nixpkgs.nixlore.dev>
In-Reply-To: <390893@nixpkgs.nixlore.dev>
References: <390893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390893/commits/01cee7e80ec9114a077a1c5e99b0e75528b2690c
X-GitHub-Login: heisfer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-grip/package.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/go/go-grip/package.nix

diff --git a/pkgs/by-name/go/go-grip/package.nix b/pkgs/by-name/go/go-grip/package.nix
new file mode 100644
index 000000000000..a7c5b6660b09
--- /dev/null
+++ b/pkgs/by-name/go/go-grip/package.nix
@@ -0,0 +1,29 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+  gitUpdater,
+}:
+buildGoModule rec {
+  pname = "go-grip";
+  version = "0.5.6";
+
+  src = fetchFromGitHub {
+    owner = "chrishrb";
+    repo = "go-grip";
+    tag = "v${version}";
+    hash = "sha256-c3tl5nALPqIAMSqjbbQDi6mN6M1mKJvzxxDHcj/QyuY=";
+  };
+
+  vendorHash = "sha256-aU6vo/uqJzctD7Q8HPFzHXVVJwMmlzQXhAA6LSkRAow=";
+
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+
+  meta = {
+    description = "Preview Markdown files locally before committing them";
+    homepage = "https://github.com/chrishrb/go-grip";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ heisfer ];
+    mainProgram = "go-grip";
+  };
+}
