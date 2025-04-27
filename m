From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] python313Packages.notifications-android-tv: unbreak with pythonRelaxDeps
Date: Sun, 27 Apr 2025 01:36:55 +0000
Message-ID: <402181.patch.0660f6e01cfe@nixpkgs.nixlore.dev>
In-Reply-To: <402181@nixpkgs.nixlore.dev>
References: <402181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402181/commits/0660f6e01cfef70119710337adeba0b6b3716662
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/notifications-android-tv/default.nix         | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/notifications-android-tv/default.nix b/pkgs/development/python-modules/notifications-android-tv/default.nix
index ae5e5417d76c..ee52b7e54eab 100644
--- a/pkgs/development/python-modules/notifications-android-tv/default.nix
+++ b/pkgs/development/python-modules/notifications-android-tv/default.nix
@@ -23,6 +23,8 @@ buildPythonPackage rec {
     hash = "sha256-JUvxxVCiQtywAWU5AYnPm4SueIWIXkzLxPYveVXpc2E=";
   };
 
+  pythonRelaxDeps = [ "httpx" ];
+
   nativeBuildInputs = [ poetry-core ];
 
   propagatedBuildInputs = [ httpx ];
