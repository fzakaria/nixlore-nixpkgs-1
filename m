From: "annalee" <150648636+a-n-n-a-l-e-e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.cvxpy: build on darwin
Date: Tue, 21 Nov 2023 20:43:48 +0000
Message-ID: <269040.patch.41403c797237@nixpkgs.nixlore.dev>
In-Reply-To: <269040@nixpkgs.nixlore.dev>
References: <269040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269040/commits/41403c79723742a421ac5052735a6235e3753522
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cvxpy/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/cvxpy/default.nix b/pkgs/development/python-modules/cvxpy/default.nix
index 3d34b6edda8a..09085d1914a6 100644
--- a/pkgs/development/python-modules/cvxpy/default.nix
+++ b/pkgs/development/python-modules/cvxpy/default.nix
@@ -31,6 +31,7 @@ buildPythonPackage rec {
   # we need to patch out numpy version caps from upstream
   postPatch = ''
     sed -i 's/\(numpy>=[0-9.]*\),<[0-9.]*;/\1;/g' pyproject.toml
+    # add a comment to trigger rebuilds. do not commit to master.
   '';
 
   nativeBuildInputs = [
