From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] lib.mkOptions: allow arbitrary option metadata
Date: Wed, 11 Sep 2024 14:01:47 +0000
Message-ID: <341199.patch.45b1c5fdc6b8@nixpkgs.nixlore.dev>
In-Reply-To: <341199@nixpkgs.nixlore.dev>
References: <341199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341199/commits/45b1c5fdc6b8c2340252a1d103eb90acb8ff3f0b
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/options.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/lib/options.nix b/lib/options.nix
index f4d0d9d36cfc..fa89ce205bc6 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -85,6 +85,7 @@ rec {
     visible ? null,
     # Whether the option can be set only once
     readOnly ? null,
+    meta ? {},
     } @ attrs:
     attrs // { _type = "option"; };
 
