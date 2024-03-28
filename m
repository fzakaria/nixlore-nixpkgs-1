From: "Rucadi" <Ruben.cano96@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nodejs_18: Add comment to warn about ffi-napi compatibility problem to prevent updating to newer versions.
Date: Thu, 28 Mar 2024 18:48:53 +0000
Message-ID: <299809.patch.49adc35edc6a@nixpkgs.nixlore.dev>
In-Reply-To: <299809@nixpkgs.nixlore.dev>
References: <299809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299809/commits/49adc35edc6af66d789c1399cd9c6452a4761fd2
X-GitHub-Login: Rucadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/v18.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/web/nodejs/v18.nix b/pkgs/development/web/nodejs/v18.nix
index bc86d6c89dbd..a4121b9575fd 100644
--- a/pkgs/development/web/nodejs/v18.nix
+++ b/pkgs/development/web/nodejs/v18.nix
@@ -19,6 +19,9 @@ let
 in
 buildNodejs {
   inherit enableNpm;
+  # The change to minor version 18.20.0 breaks compatibility with ffi-napi
+  # This breaks the compilation of some nix packages.
+  # While this is investigated and fixed, do not upgrade the minor version.
   version = "18.19.1";
   sha256 = "sha256-CQ+WouzeCAtrOCxtZCvKXQvkcCp4y1Vb578CsgvRbe0=";
   patches = [
