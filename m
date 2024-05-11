From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers-list: create a field `inactivityReason`
Date: Sat, 11 May 2024 05:19:37 +0000
Message-ID: <310759.patch.306d21d61893@nixpkgs.nixlore.dev>
In-Reply-To: <310759@nixpkgs.nixlore.dev>
References: <310759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310759/commits/306d21d61893e74aecbec817a7688e89ff95c97f
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Default null; should be a free-form string explaining why the maintainer
became inactive.

The most immediate use of this attribute is to mark maintainers that are
not contributing to Nixpkgs from a long amount of time. Nonetheless it can
be used to mark any *long term inactivity*.
---
 lib/tests/maintainer-module.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/lib/tests/maintainer-module.nix b/lib/tests/maintainer-module.nix
index afa12587a98d..143704ba0a59 100644
--- a/lib/tests/maintainer-module.nix
+++ b/lib/tests/maintainer-module.nix
@@ -28,5 +28,9 @@ in {
       });
       default = [];
     };
+    inactivityReason = lib.mkOption {
+      type = types.nullOr types.str;
+      default = null;
+    };
   };
 }
