From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] turtle: fix build by relax pygit2 dependency
Date: Thu, 12 Sep 2024 14:58:42 +0000
Message-ID: <341400.patch.8ed7f0351438@nixpkgs.nixlore.dev>
In-Reply-To: <341400@nixpkgs.nixlore.dev>
References: <341400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341400/commits/8ed7f0351438d12f6b4553ce87ca4cca183c50de
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/turtle/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/tu/turtle/package.nix b/pkgs/by-name/tu/turtle/package.nix
index 446a4bde3bed..824f6dd24a4c 100644
--- a/pkgs/by-name/tu/turtle/package.nix
+++ b/pkgs/by-name/tu/turtle/package.nix
@@ -41,6 +41,9 @@ python3Packages.buildPythonApplication rec {
     dbus-python
   ];
 
+  # Upstream requiring pygit2==1.14.1
+  pythonRelaxDeps = [ "pygit2" ];
+
   postInstall = ''
     python ./install.py install
   '';
