From: =?utf-8?q?Luka_Bla=C5=A1kovi=C4=87?= <lblasc@tvbeat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nats: fix infinite recursion when validating config
Date: Thu, 13 Mar 2025 07:09:12 +0000
Message-ID: <389440.patch.6e11c0bf79f6@nixpkgs.nixlore.dev>
In-Reply-To: <389440@nixpkgs.nixlore.dev>
References: <389440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389440/commits/6e11c0bf79f689fc014a5d5d0639ed9b908670ce
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/nats.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/nats.nix b/nixos/modules/services/networking/nats.nix
index b3ea8a8668d4..57765c9d2449 100644
--- a/nixos/modules/services/networking/nats.nix
+++ b/nixos/modules/services/networking/nats.nix
@@ -22,8 +22,8 @@ let
           nativeBuildInputs = [ nats-server ];
         }
         ''
-          nats-server --config "${configFile}" -t
-          ln -s "${configFile}" "$out"
+          nats-server --config "${file}" -t
+          ln -s "${file}" "$out"
         ''
     ) { };
 
