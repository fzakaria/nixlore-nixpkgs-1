From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] robotframework-tidy: relax rich-click constraint
Date: Wed, 13 Nov 2024 17:30:45 +0000
Message-ID: <355714.patch.6e0a8cdda949@nixpkgs.nixlore.dev>
In-Reply-To: <355714@nixpkgs.nixlore.dev>
References: <355714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355714/commits/6e0a8cdda949fa20a878403cc635679b8e85b884
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/robotframework-tidy/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ro/robotframework-tidy/package.nix b/pkgs/by-name/ro/robotframework-tidy/package.nix
index eeeaf1bbc986..f2a0b694ea25 100644
--- a/pkgs/by-name/ro/robotframework-tidy/package.nix
+++ b/pkgs/by-name/ro/robotframework-tidy/package.nix
@@ -18,6 +18,8 @@ python3.pkgs.buildPythonApplication rec {
 
   build-system = with python3.pkgs; [ setuptools ];
 
+  pythonRelaxDeps = [ "rich-click" ];
+
   dependencies = with python3.pkgs; [
     robotframework
     click
