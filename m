From: "oluceps" <i@oluceps.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/test/dae: disable waiting network
Date: Wed, 21 Aug 2024 08:17:09 +0000
Message-ID: <336286.patch.6c22d08406c2@nixpkgs.nixlore.dev>
In-Reply-To: <336286@nixpkgs.nixlore.dev>
References: <336286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336286/commits/6c22d08406c232a8591443d8053facae6cffcc5c
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/dae.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/dae.nix b/nixos/tests/dae.nix
index 42a2eb5fe0be..4b856450d9e1 100644
--- a/nixos/tests/dae.nix
+++ b/nixos/tests/dae.nix
@@ -15,7 +15,7 @@ import ./make-test-python.nix ({ lib, pkgs, ... }: {
     services.dae = {
       enable = true;
       config = ''
-        global{}
+        global { disable_waiting_network: true }
         routing{}
       '';
     };
