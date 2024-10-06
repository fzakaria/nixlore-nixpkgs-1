From: "Noah Markert" <RamReso@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] flyway: fix version check removed flag jarDirs, because it is not used
Date: Sun, 06 Oct 2024 17:43:59 +0000
Message-ID: <346911.patch.cfba4c287a57@nixpkgs.nixlore.dev>
In-Reply-To: <346911@nixpkgs.nixlore.dev>
References: <346911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346911/commits/cfba4c287a5795a13d5e62badff55fb127043634
X-GitHub-Login: RamReso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flyway/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/fl/flyway/package.nix b/pkgs/by-name/fl/flyway/package.nix
index 1e2c189439c0..c27b44f28961 100644
--- a/pkgs/by-name/fl/flyway/package.nix
+++ b/pkgs/by-name/fl/flyway/package.nix
@@ -19,7 +19,6 @@ stdenv.mkDerivation (finalAttrs: {
       --add-flags "-Djava.security.egd=file:/dev/../dev/urandom" \
       --add-flags "-classpath '$out/share/flyway/lib/*:$out/share/flyway/drivers/*'" \
       --add-flags "org.flywaydb.commandline.Main" \
-      --add-flags "-jarDirs='$out/share/flyway/jars'"
   '';
   passthru.tests = {
     version = testers.testVersion { package = finalAttrs.finalPackage; };
