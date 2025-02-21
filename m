From: "Shobhit Aggarawal" <97778494+Shobhit0109@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Update jetkins package.nix
Date: Fri, 21 Feb 2025 12:23:57 +0000
Message-ID: <383917.patch.ac8af2528c0b@nixpkgs.nixlore.dev>
In-Reply-To: <383917@nixpkgs.nixlore.dev>
References: <383917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383917/commits/ac8af2528c0b2eb1a6ff89e1b6d644996280bbff
X-GitHub-Login: Shobhit0109
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added jetkins-server for starting the war file.
---
 pkgs/by-name/je/jenkins/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/je/jenkins/package.nix b/pkgs/by-name/je/jenkins/package.nix
index 13854ecb5bd4..93476df70288 100644
--- a/pkgs/by-name/je/jenkins/package.nix
+++ b/pkgs/by-name/je/jenkins/package.nix
@@ -38,6 +38,9 @@ stdenv.mkDerivation rec {
 
     makeWrapper "${openjdk}/bin/java" "$out/bin/jenkins-cli" \
       --add-flags "-jar $out/share/jenkins-cli.jar"
+
+    makeWrapper "${openjdk}/bin/java" "$out/bin/jenkins-server" \
+      --add-flags "-jar $out/webapps/jenkins.war"
   '';
 
   passthru = {
