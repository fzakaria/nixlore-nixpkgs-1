From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rabbit: fix build, relax dependencies
Date: Fri, 07 Mar 2025 11:26:45 +0000
Message-ID: <387879.patch.8f6fc1e620c7@nixpkgs.nixlore.dev>
In-Reply-To: <387879@nixpkgs.nixlore.dev>
References: <387879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387879/commits/8f6fc1e620c7432d64a318630c2b59fbfbbfa35b
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rabbit/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ra/rabbit/package.nix b/pkgs/by-name/ra/rabbit/package.nix
index 4db22b625251..e13cc97328a0 100644
--- a/pkgs/by-name/ra/rabbit/package.nix
+++ b/pkgs/by-name/ra/rabbit/package.nix
@@ -18,6 +18,10 @@ python3.pkgs.buildPythonApplication rec {
 
   pythonRelaxDeps = [
     "numpy"
+    "scikit-learn"
+    "scipy"
+    "tqdm"
+    "urllib3"
   ];
 
   build-system = with python3.pkgs; [
