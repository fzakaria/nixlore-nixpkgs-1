From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/19] python3Packages.python-magic: unset LC_ALL at the end of checks
Date: Thu, 20 Feb 2025 22:07:30 +0000
Message-ID: <383766.patch.f2487d1b69b1@nixpkgs.nixlore.dev>
In-Reply-To: <383766@nixpkgs.nixlore.dev>
References: <383766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383766/commits/f2487d1b69b1aac5a9ad720350ccadd38643dea6
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-magic/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/python-magic/default.nix b/pkgs/development/python-modules/python-magic/default.nix
index c84659014b71..ee9503865f70 100644
--- a/pkgs/development/python-modules/python-magic/default.nix
+++ b/pkgs/development/python-modules/python-magic/default.nix
@@ -44,6 +44,10 @@ buildPythonPackage rec {
     export LC_ALL=en_US.UTF-8
   '';
 
+  postCheck = ''
+    unset LC_ALL
+  '';
+
   nativeCheckInputs = [ pytestCheckHook ];
 
   meta = with lib; {
