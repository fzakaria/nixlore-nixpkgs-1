From: "Andrew Kvalheim" <andrew@kvalhe.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchsvn: add system certificate authorities bundle
Date: Sun, 17 Nov 2024 22:57:39 +0000
Message-ID: <356829.patch.934079c635cd@nixpkgs.nixlore.dev>
In-Reply-To: <356829@nixpkgs.nixlore.dev>
References: <356829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356829/commits/934079c635cd130b556dc2af7e8176f29681f6db
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves #356541
---
 pkgs/build-support/fetchsvn/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/fetchsvn/default.nix b/pkgs/build-support/fetchsvn/default.nix
index 203a145b6434..c180ec899696 100644
--- a/pkgs/build-support/fetchsvn/default.nix
+++ b/pkgs/build-support/fetchsvn/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenvNoCC, buildPackages
-, subversion, glibcLocales, sshSupport ? true, openssh ? null
+, cacert, subversion, glibcLocales, sshSupport ? true, openssh ? null
 }:
 
 { url, rev ? "HEAD", sha256 ? "", hash ? ""
@@ -38,7 +38,7 @@ else
 stdenvNoCC.mkDerivation {
   name = name_;
   builder = ./builder.sh;
-  nativeBuildInputs = [ subversion glibcLocales ]
+  nativeBuildInputs = [ cacert subversion glibcLocales ]
     ++ lib.optional sshSupport openssh;
 
   SVN_SSH = if sshSupport then "${buildPackages.openssh}/bin/ssh" else null;
