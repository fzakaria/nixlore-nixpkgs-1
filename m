From: "keksdudel" <keksdudel@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eduvpn-client: symlink share folder into package root
Date: Wed, 23 Apr 2025 21:01:34 +0000
Message-ID: <401237.patch.0b1138397c3b@nixpkgs.nixlore.dev>
In-Reply-To: <401237@nixpkgs.nixlore.dev>
References: <401237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401237/commits/0b1138397c3bf7e21d660b3c69732159623ee6cf
X-GitHub-Login: keksdudel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/eduvpn-client/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ed/eduvpn-client/package.nix b/pkgs/by-name/ed/eduvpn-client/package.nix
index 8bccd6c70fee..c5f26ab71b49 100644
--- a/pkgs/by-name/ed/eduvpn-client/package.nix
+++ b/pkgs/by-name/ed/eduvpn-client/package.nix
@@ -40,6 +40,10 @@ python3Packages.buildPythonApplication rec {
     setuptools
   ];
 
+  postInstall = ''
+    ln -s $out/${python3Packages.python.sitePackages}/eduvpn/data/share/ $out/share
+  '';
+
   checkInputs = with python3Packages; [
     pytestCheckHook
   ];
