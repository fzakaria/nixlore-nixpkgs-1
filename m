From: "Daniel Fahey" <daniel.fahey@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] protonmail-bridge-gui: fix whitespace in cmakeFlags Use __structuredAttrs after 53f550b
Date: Mon, 21 Oct 2024 16:44:00 +0000
Message-ID: <350283.patch.f78bd97f4c57@nixpkgs.nixlore.dev>
In-Reply-To: <350283@nixpkgs.nixlore.dev>
References: <350283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350283/commits/f78bd97f4c57ebb4371a6633e23e6a22744e125e
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/protonmail-bridge-gui/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pr/protonmail-bridge-gui/package.nix b/pkgs/by-name/pr/protonmail-bridge-gui/package.nix
index 71468c9540d2..816a534fc384 100644
--- a/pkgs/by-name/pr/protonmail-bridge-gui/package.nix
+++ b/pkgs/by-name/pr/protonmail-bridge-gui/package.nix
@@ -65,6 +65,8 @@ stdenv.mkDerivation (finalAttrs: {
     sed -i "/add_subdirectory(bridge-gui-tester)/d" CMakeLists.txt
   '';
 
+  __structuredAttrs = true; # to allow spaces in `cmakeFlags`
+
   cmakeFlags = [
     "-DBRIDGE_APP_FULL_NAME=Proton Mail Bridge"
     "-DBRIDGE_VENDOR=Proton AG"
