From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] i3altlayout: remove enum-compat
Date: Fri, 14 Feb 2025 23:04:55 +0000
Message-ID: <382160.patch.c1c82b4d75c7@nixpkgs.nixlore.dev>
In-Reply-To: <382160@nixpkgs.nixlore.dev>
References: <382160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382160/commits/c1c82b4d75c75df12cff1314c86a032c3516ee36
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/i3/altlayout.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/i3/altlayout.nix b/pkgs/applications/window-managers/i3/altlayout.nix
index f6f1ecf20c1a..f798ddc676f1 100644
--- a/pkgs/applications/window-managers/i3/altlayout.nix
+++ b/pkgs/applications/window-managers/i3/altlayout.nix
@@ -9,7 +9,9 @@ python3Packages.buildPythonApplication rec {
     sha256 = "1h0phf3s6ljffxw0bs73k041wildaz01h37iv5mxhami41wrh4qf";
   };
 
-  pythonPath = with python3Packages; [ enum-compat i3ipc docopt ];
+  pythonRemoveDeps = [ "enum-compat" ];
+
+  pythonPath = with python3Packages; [ i3ipc docopt ];
 
   doCheck = false;
 
