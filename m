From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] litellm: init at 1.63.11
Date: Sun, 16 Mar 2025 09:57:25 +0000
Message-ID: <390340.patch.40ca6d3c0459@nixpkgs.nixlore.dev>
In-Reply-To: <390340@nixpkgs.nixlore.dev>
References: <390340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390340/commits/40ca6d3c0459630d91db8408de0edd8ed59fe052
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/litellm/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)
 create mode 100644 pkgs/by-name/li/litellm/package.nix

diff --git a/pkgs/by-name/li/litellm/package.nix b/pkgs/by-name/li/litellm/package.nix
new file mode 100644
index 000000000000..f9e21ee0dc6f
--- /dev/null
+++ b/pkgs/by-name/li/litellm/package.nix
@@ -0,0 +1,13 @@
+{ python3Packages }:
+
+let
+  litellm = python3Packages.litellm;
+in
+python3Packages.toPythonApplication (
+  litellm.overridePythonAttrs (oldAttrs: {
+    dependencies =
+      (oldAttrs.dependencies or [ ])
+      ++ litellm.optional-dependencies.proxy
+      ++ litellm.optional-dependencies.extra_proxy;
+  })
+)
