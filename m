From: "ymstnt" <21342713+ymstnt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pocket-id: adopt test to breaking changes introduced in v1.0.0
Date: Sun, 25 May 2025 11:41:21 +0000
Message-ID: <410768.patch.2c396c8c5331@nixpkgs.nixlore.dev>
In-Reply-To: <410768@nixpkgs.nixlore.dev>
References: <410768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410768/commits/2c396c8c533172cacdba6add64ce1b91d6ece31c
X-GitHub-Login: ymstnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/pocket-id.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/tests/pocket-id.nix b/nixos/tests/pocket-id.nix
index 753fa251473f..04911f4ae073 100644
--- a/nixos/tests/pocket-id.nix
+++ b/nixos/tests/pocket-id.nix
@@ -16,8 +16,6 @@ import ./make-test-python.nix (
             enable = true;
             settings = {
               PORT = 10001;
-              INTERNAL_BACKEND_URL = "http://localhost:10002";
-              BACKEND_PORT = 10002;
             };
           };
         };
@@ -35,7 +33,7 @@ import ./make-test-python.nix (
         machine.wait_for_unit("pocket-id-frontend.service")
         machine.wait_for_open_port(${toString settings.PORT})
 
-        backend_status = machine.succeed("curl -L -o /tmp/backend-output -w '%{http_code}' http://localhost:${toString settings.BACKEND_PORT}/api/users/me")
+        backend_status = machine.succeed("curl -L -o /tmp/backend-output -w '%{http_code}' http://localhost:${toString settings.PORT}/api/users/me")
         assert backend_status == "401"
         machine.succeed("grep 'You are not signed in' /tmp/backend-output")
 
