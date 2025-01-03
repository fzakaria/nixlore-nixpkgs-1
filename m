From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/55] python313Packages.home-assistant-chip-wheels: hackfix pylint dep
Date: Fri, 03 Jan 2025 14:29:55 +0000
Message-ID: <370625.patch.b8327e3728dc@nixpkgs.nixlore.dev>
In-Reply-To: <370625@nixpkgs.nixlore.dev>
References: <370625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370625/commits/b8327e3728dc963aef5e9457f47ff8119568d7c0
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/home-assistant-chip-wheels/default.nix      | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix b/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix
index 16c51f4e537a..584858a36bd3 100644
--- a/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix
+++ b/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix
@@ -44,6 +44,7 @@
   pyserial,
   python,
   python-daemon,
+  pythonOlder,
   pyyaml,
   requests,
   setuptools,
@@ -200,7 +201,7 @@ stdenv.mkDerivation rec {
         pyelftools
         pygments
         pykwalify
-        pylint
+        (pylint.overridePythonAttrs { doCheck = pythonOlder "3.13"; })
         pyperclip
         pyserial
         python-daemon
