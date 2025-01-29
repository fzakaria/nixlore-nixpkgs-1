From: "Immae" <immae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Allow "package" key in Cargo.toml dependencies
Date: Wed, 29 Jan 2025 10:21:55 +0000
Message-ID: <377721.patch.391618a164de@nixpkgs.nixlore.dev>
In-Reply-To: <377721@nixpkgs.nixlore.dev>
References: <377721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377721/commits/391618a164de2b471bda0914ccd8456c7912bdb1
X-GitHub-Login: immae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/replace-workspace-values.py | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/build-support/rust/replace-workspace-values.py b/pkgs/build-support/rust/replace-workspace-values.py
index 003023ff2560..6248df351bb4 100644
--- a/pkgs/build-support/rust/replace-workspace-values.py
+++ b/pkgs/build-support/rust/replace-workspace-values.py
@@ -53,6 +53,9 @@ def replace_key(
             if optional:
                 final["optional"] = True
 
+            if "package" in local_dep:
+                final["package"] = local_dep.pop("package)
+
             if local_dep:
                 raise Exception(f"Unhandled keys in inherited dependency {key}: {local_dep}")
 
