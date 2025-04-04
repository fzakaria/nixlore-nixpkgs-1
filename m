From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.snowflake-connector-python: fix build; relax pyopenssl
Date: Fri, 04 Apr 2025 22:55:18 +0000
Message-ID: <396142.patch.121d0b54eab7@nixpkgs.nixlore.dev>
In-Reply-To: <396142@nixpkgs.nixlore.dev>
References: <396142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396142/commits/121d0b54eab757107943de11d965372b8af3c29c
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/snowflake-connector-python/default.nix     | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/snowflake-connector-python/default.nix b/pkgs/development/python-modules/snowflake-connector-python/default.nix
index 3df54d42eaa8..5d40e92891a6 100644
--- a/pkgs/development/python-modules/snowflake-connector-python/default.nix
+++ b/pkgs/development/python-modules/snowflake-connector-python/default.nix
@@ -66,6 +66,10 @@ buildPythonPackage rec {
     typing-extensions
   ];
 
+  pythonRelaxDeps = [
+    "pyopenssl"
+  ];
+
   optional-dependencies = {
     pandas = [
       pandas
