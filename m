From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv: fix nix develop
Date: Mon, 09 Dec 2024 18:18:58 +0000
Message-ID: <363672.patch.2332759d7abf@nixpkgs.nixlore.dev>
In-Reply-To: <363672@nixpkgs.nixlore.dev>
References: <363672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363672/commits/2332759d7abfa3c9cd8bd17d27e9db94fbce1327
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was introduced in #360466.
---
 pkgs/stdenv/generic/setup.sh | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 04382f4a8933..541689287970 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -450,7 +450,9 @@ concatStringsSep() {
             -a*)
                 # \036 is the "record separator" character. We assume that this will never need to be part of
                 # an argument string we create here. If anyone ever hits this limitation: Feel free to refactor.
-                local IFS=$'\036' ;;
+                # To avoid leaking an unescaped rs character when dumping the environment with nix, we use printf
+                # in a subshell.
+                local IFS="$(printf '\036')" ;;
             *)
                 local IFS=" " ;;
 
