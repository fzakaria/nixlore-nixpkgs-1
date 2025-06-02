From: "Pascal Bach" <pascal.bach@nextrem.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/minio: replace deprecated mc config host command
Date: Mon, 02 Jun 2025 08:07:31 +0000
Message-ID: <413167.patch.2cfd1dd19aae@nixpkgs.nixlore.dev>
In-Reply-To: <413167@nixpkgs.nixlore.dev>
References: <413167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413167/commits/2cfd1dd19aaeb1315ca0bf74f871140f7f6c637a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/minio.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/minio.nix b/nixos/tests/minio.nix
index dfe7f169def1..baef07aec993 100644
--- a/nixos/tests/minio.nix
+++ b/nixos/tests/minio.nix
@@ -82,7 +82,7 @@ in
 
     # Create a test bucket on the server
     machine.succeed(
-        "mc config host add minio http://localhost:9000 ${accessKey} ${secretKey} --api s3v4"
+        "mc alias set minio http://localhost:9000 ${accessKey} ${secretKey} --api s3v4"
     )
     machine.succeed("mc mb minio/test-bucket")
     machine.succeed("${minioPythonScript}")
@@ -101,7 +101,7 @@ in
 
     # Create a test bucket on the server
     machine.succeed(
-        "mc config host add minio https://localhost:9000 ${accessKey} ${secretKey} --api s3v4"
+        "mc alias set minio https://localhost:9000 ${accessKey} ${secretKey} --api s3v4"
     )
     machine.succeed("mc --insecure mb minio/test-bucket")
     machine.succeed("${minioPythonScript} tls")
