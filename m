From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] stdenv: concatStringsSep: quote ${sep}
Date: Sun, 09 Jun 2024 19:53:34 +0000
Message-ID: <318614.patch.64eaa6318185@nixpkgs.nixlore.dev>
In-Reply-To: <318614@nixpkgs.nixlore.dev>
References: <318614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318614/commits/64eaa6318185fe0c3e54b0e4e0f2d5b12ebe34ab
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/setup.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 7666360fb7bb..5c9b2c1064db 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -382,7 +382,7 @@ concatStringsSep() {
                 local IFS="$sep"
                 echo -n "${nameref[*]}" ;;
             *)
-                echo -n "${nameref// /${sep}}" ;;
+                echo -n "${nameref// /"${sep}"}" ;;
         esac
     fi
 }
