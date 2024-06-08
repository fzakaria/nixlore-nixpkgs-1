From: "Cassandra" <git@sapphicco.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] s3ql: add `packaging` run-time dependency
Date: Sat, 08 Jun 2024 08:09:11 +0000
Message-ID: <318206.patch.63219730067b@nixpkgs.nixlore.dev>
In-Reply-To: <318206@nixpkgs.nixlore.dev>
References: <318206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318206/commits/63219730067bc9e36207b9c03c927250194042b9
X-GitHub-Login: SapphicCode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/backup/s3ql/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/backup/s3ql/default.nix b/pkgs/tools/backup/s3ql/default.nix
index 701fccabe4fa..57eb5213e179 100644
--- a/pkgs/tools/backup/s3ql/default.nix
+++ b/pkgs/tools/backup/s3ql/default.nix
@@ -20,6 +20,8 @@ python3.pkgs.buildPythonApplication rec {
 
   build-system = with python3.pkgs; [ setuptools ];
 
+  dependencies = with python3.pkgs; [ packaging ];
+
   nativeBuildInputs = [ which ] ++ (with python3.pkgs; [ cython ]);
 
   propagatedBuildInputs = with python3.pkgs; [
