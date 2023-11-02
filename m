From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/16] nixos/tests/ncdns: disable resolved
Date: Thu, 02 Nov 2023 07:58:57 +0000
Message-ID: <264967.patch.50559ed46303@nixpkgs.nixlore.dev>
In-Reply-To: <264967@nixpkgs.nixlore.dev>
References: <264967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264967/commits/50559ed46303c6e72c40ced9aa81a97a7925fc30
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/ncdns.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/tests/ncdns.nix b/nixos/tests/ncdns.nix
index 3ce39ed3cb55..243698ead757 100644
--- a/nixos/tests/ncdns.nix
+++ b/nixos/tests/ncdns.nix
@@ -58,6 +58,9 @@ in
       identity.address    = "1.0.0.1";
     };
 
+    # Occupies port 53 otherwise
+    services.resolved.enable = false;
+
     services.pdns-recursor.enable = true;
     services.pdns-recursor.resolveNamecoin = true;
 
