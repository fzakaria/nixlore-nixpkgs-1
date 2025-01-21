From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.accelerate: disable
Date: Tue, 21 Jan 2025 12:45:59 +0000
Message-ID: <375523.patch.6f469b960f28@nixpkgs.nixlore.dev>
In-Reply-To: <375523@nixpkgs.nixlore.dev>
References: <375523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375523/commits/6f469b960f28613b20122161531b1004722e022d
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/accelerate/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/accelerate/default.nix b/pkgs/development/python-modules/accelerate/default.nix
index ca17eda23dcb..94dbd89af302 100644
--- a/pkgs/development/python-modules/accelerate/default.nix
+++ b/pkgs/development/python-modules/accelerate/default.nix
@@ -34,6 +34,9 @@ buildPythonPackage rec {
   version = "1.3.0";
   pyproject = true;
 
+  # Dynamo is not supported on Python 3.13+
+  disabled = pythonAtLeast "3.13";
+
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "accelerate";
