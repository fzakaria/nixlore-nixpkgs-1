From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] python312Packages.pandas: remove leading `\` in postPatch
Date: Tue, 22 Apr 2025 10:30:32 +0000
Message-ID: <400799.patch.2ac481bc3e34@nixpkgs.nixlore.dev>
In-Reply-To: <400799@nixpkgs.nixlore.dev>
References: <400799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400799/commits/2ac481bc3e349357ba560b2d6c51bdb1348f6e6d
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes adding a new command to `postPatch` not get interpreted as another
`substituteInPlace` argument.
---
 pkgs/development/python-modules/pandas/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pandas/default.nix b/pkgs/development/python-modules/pandas/default.nix
index 122d5d1b538d..2cb644c2cd49 100644
--- a/pkgs/development/python-modules/pandas/default.nix
+++ b/pkgs/development/python-modules/pandas/default.nix
@@ -87,7 +87,7 @@ let
     postPatch = ''
       substituteInPlace pyproject.toml \
         --replace-fail "meson-python==0.13.1" "meson-python>=0.13.1" \
-        --replace-fail "meson==1.2.1" "meson>=1.2.1" \
+        --replace-fail "meson==1.2.1" "meson>=1.2.1"
     '';
 
     nativeBuildInputs = [
