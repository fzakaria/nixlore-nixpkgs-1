From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/renovate: allow AF_UNIX access
Date: Tue, 02 Jul 2024 18:12:51 +0000
Message-ID: <324114.patch.787354f63c3c@nixpkgs.nixlore.dev>
In-Reply-To: <324114@nixpkgs.nixlore.dev>
References: <324114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324114/commits/787354f63c3cda0c0fe312305e710ff8336327eb
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

renovate can update nix dependencies, which results in nix trying to communicate with the nix-daemon over a unix socket.
---
 nixos/modules/services/misc/renovate.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/misc/renovate.nix b/nixos/modules/services/misc/renovate.nix
index 25a719c91cbd..9062b7424b68 100644
--- a/nixos/modules/services/misc/renovate.nix
+++ b/nixos/modules/services/misc/renovate.nix
@@ -128,6 +128,7 @@ in
         RestrictAddressFamilies = [
           "AF_INET"
           "AF_INET6"
+          "AF_UNIX"
         ];
         RestrictNamespaces = true;
         RestrictRealtime = true;
