From: "andle" <andrew.le197@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix(utils): remove unnecessary `$` from variable in arithmetic
Date: Sun, 09 Feb 2025 04:42:22 +0000
Message-ID: <380537.patch.0149ffd51189@nixpkgs.nixlore.dev>
In-Reply-To: <380537@nixpkgs.nixlore.dev>
References: <380537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380537/commits/0149ffd51189c9459e391a8c588ef7514681e97e
X-GitHub-Login: andrew-lele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/utils.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
index d0279083bcd7..251e0460dd03 100644
--- a/nixos/lib/utils.nix
+++ b/nixos/lib/utils.nix
@@ -377,7 +377,7 @@ let
          <<'EOF'
         ${toJSON set}
         EOF
-        (( ! $inherit_errexit_enabled )) && shopt -u inherit_errexit
+        (( ! inherit_errexit_enabled )) && shopt -u inherit_errexit
       '';
 
     /*
