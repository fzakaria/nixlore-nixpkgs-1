From: "Infinidoge" <infinidoge@inx.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] xonsh.xontribs: init empty package set
Date: Thu, 13 Feb 2025 22:05:27 +0000
Message-ID: <381874.patch.c922aecbc361@nixpkgs.nixlore.dev>
In-Reply-To: <381874@nixpkgs.nixlore.dev>
References: <381874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381874/commits/c922aecbc36187a48b82a57316c56c1f6e16f5f5
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xo/xonsh/unwrapped.nix        | 2 ++
 pkgs/by-name/xo/xonsh/xontribs/default.nix | 5 +++++
 2 files changed, 7 insertions(+)
 create mode 100644 pkgs/by-name/xo/xonsh/xontribs/default.nix

diff --git a/pkgs/by-name/xo/xonsh/unwrapped.nix b/pkgs/by-name/xo/xonsh/unwrapped.nix
index 677b2f49b2d2..3e7686d340c2 100644
--- a/pkgs/by-name/xo/xonsh/unwrapped.nix
+++ b/pkgs/by-name/xo/xonsh/unwrapped.nix
@@ -23,6 +23,7 @@
 
   nix-update-script,
   python,
+  callPackage,
 }:
 
 buildPythonPackage rec {
@@ -122,6 +123,7 @@ buildPythonPackage rec {
     shellPath = "/bin/xonsh";
     wrapper = throw "The top-level xonsh package is now wrapped. Use it directly.";
     updateScript = nix-update-script { };
+    xontribs = import ./xontribs { inherit callPackage; };
   };
 
   meta = {
diff --git a/pkgs/by-name/xo/xonsh/xontribs/default.nix b/pkgs/by-name/xo/xonsh/xontribs/default.nix
new file mode 100644
index 000000000000..162a5bdf52f4
--- /dev/null
+++ b/pkgs/by-name/xo/xonsh/xontribs/default.nix
@@ -0,0 +1,5 @@
+{
+  callPackage,
+}:
+{
+}
