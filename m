From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] /default.nix: Add entrypoint library
Date: Sun, 27 Apr 2025 13:57:35 +0000
Message-ID: <402298.patch.0e1ef5426a8a@nixpkgs.nixlore.dev>
In-Reply-To: <402298@nixpkgs.nixlore.dev>
References: <402298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402298/commits/0e1ef5426a8a7ff588318723887c143710351f22
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/default.nix b/default.nix
index bdab048245e2..ba04e64024ae 100644
--- a/default.nix
+++ b/default.nix
@@ -27,4 +27,7 @@ if !builtins ? nixVersion || builtins.compareVersions requiredVersion builtins.n
 
 else
 
-  import ./pkgs/top-level/impure.nix
+  import ./pkgs/abs/default.nix // {
+    /** Legacy Nixpkgs entrypoint */
+    __functor = _: import ./pkgs/top-level/impure.nix;
+  }
