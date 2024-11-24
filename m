From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arduino: fix fhsenv version
Date: Sun, 24 Nov 2024 15:25:23 +0000
Message-ID: <358738.patch.b6ef6fe53aa9@nixpkgs.nixlore.dev>
In-Reply-To: <358738@nixpkgs.nixlore.dev>
References: <358738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358738/commits/b6ef6fe53aa9c7eddf710371dbd6cba940aea7f8
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/embedded/arduino/arduino-core/chrootenv.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/embedded/arduino/arduino-core/chrootenv.nix b/pkgs/development/embedded/arduino/arduino-core/chrootenv.nix
index 2efab1f1e2f5..6697ecc6b192 100644
--- a/pkgs/development/embedded/arduino/arduino-core/chrootenv.nix
+++ b/pkgs/development/embedded/arduino/arduino-core/chrootenv.nix
@@ -3,7 +3,8 @@ let
   arduino-unwrapped = arduino-core-unwrapped.override { inherit withGui withTeensyduino; };
 in
 buildFHSEnv {
-  name = "arduino";
+  pname = "arduino";
+  inherit (arduino-core-unwrapped) version;
 
   targetPkgs =
     pkgs: (with pkgs; [
