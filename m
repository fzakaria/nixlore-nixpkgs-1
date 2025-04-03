From: "NotAShelf" <raf@notashelf.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] netexec: modernize
Date: Thu, 03 Apr 2025 10:52:44 +0000
Message-ID: <395723.patch.e7a3460b0af5@nixpkgs.nixlore.dev>
In-Reply-To: <395723@nixpkgs.nixlore.dev>
References: <395723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395723/commits/e7a3460b0af54517e59433b535a0ca5037ab962f
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since finalAttrs is not supported, this is just removing \with lib;`
---
 pkgs/tools/security/netexec/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/netexec/default.nix b/pkgs/tools/security/netexec/default.nix
index 4b507161da47..c8741909129e 100644
--- a/pkgs/tools/security/netexec/default.nix
+++ b/pkgs/tools/security/netexec/default.nix
@@ -111,12 +111,12 @@ buildPythonApplication rec {
     export HOME=$(mktemp -d)
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Network service exploitation tool (maintained fork of CrackMapExec)";
     homepage = "https://github.com/Pennyw0rth/NetExec";
     changelog = "https://github.com/Pennyw0rth/NetExec/releases/tag/v${version}";
-    license = licenses.bsd2;
-    maintainers = with maintainers; [ vncsb ];
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ vncsb ];
     mainProgram = "nxc";
     # FIXME: failing fixupPhase:
     # $ Rewriting #!/nix/store/<hash>-python3-3.11.7/bin/python3.11 to #!/nix/store/<hash>-python3-3.11.7
