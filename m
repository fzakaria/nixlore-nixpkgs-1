From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] clevis: rework - rename patch
Date: Fri, 08 Mar 2024 17:17:43 +0000
Message-ID: <294314.patch.aa773426af2e@nixpkgs.nixlore.dev>
In-Reply-To: <294314@nixpkgs.nixlore.dev>
References: <294314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294314/commits/aa773426af2e1f2c26d50dd6c90b570a4abb3233
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clevis/0000-tang-timeout.patch | 13 +++++++++++++
 pkgs/by-name/cl/clevis/package.nix             |  2 +-
 pkgs/by-name/cl/clevis/tang-timeout.patch      | 13 -------------
 3 files changed, 14 insertions(+), 14 deletions(-)
 create mode 100644 pkgs/by-name/cl/clevis/0000-tang-timeout.patch
 delete mode 100644 pkgs/by-name/cl/clevis/tang-timeout.patch

diff --git a/pkgs/by-name/cl/clevis/0000-tang-timeout.patch b/pkgs/by-name/cl/clevis/0000-tang-timeout.patch
new file mode 100644
index 000000000000..454541d5e77c
--- /dev/null
+++ b/pkgs/by-name/cl/clevis/0000-tang-timeout.patch
@@ -0,0 +1,13 @@
+diff --git a/src/pins/tang/clevis-decrypt-tang b/src/pins/tang/clevis-decrypt-tang
+index 72393b4..40b660f 100755
+--- a/src/pins/tang/clevis-decrypt-tang
++++ b/src/pins/tang/clevis-decrypt-tang
+@@ -101,7 +101,7 @@ xfr="$(jose jwk exc -i '{"alg":"ECMR"}' -l- -r- <<< "$clt$eph")"
+ 
+ rec_url="$url/rec/$kid"
+ ct="Content-Type: application/jwk+json"
+-if ! rep="$(curl -sfg -X POST -H "$ct" --data-binary @- "$rec_url" <<< "$xfr")"; then
++if ! rep="$(curl --connect-timeout 10 -sfg -X POST -H "$ct" --data-binary @- "$rec_url" <<< "$xfr")"; then
+     echo "Error communicating with server $url" >&2
+     exit 1
+ fi
diff --git a/pkgs/by-name/cl/clevis/package.nix b/pkgs/by-name/cl/clevis/package.nix
index 5462ba55ef47..6ba0a7285f62 100644
--- a/pkgs/by-name/cl/clevis/package.nix
+++ b/pkgs/by-name/cl/clevis/package.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
   patches = [
     # Replaces the clevis-decrypt 300s timeout to a 10s timeout
     # https://github.com/latchset/clevis/issues/289
-    ./tang-timeout.patch
+    ./0000-tang-timeout.patch
   ];
 
   postPatch = ''
diff --git a/pkgs/by-name/cl/clevis/tang-timeout.patch b/pkgs/by-name/cl/clevis/tang-timeout.patch
deleted file mode 100644
index 454541d5e77c..000000000000
--- a/pkgs/by-name/cl/clevis/tang-timeout.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/src/pins/tang/clevis-decrypt-tang b/src/pins/tang/clevis-decrypt-tang
-index 72393b4..40b660f 100755
---- a/src/pins/tang/clevis-decrypt-tang
-+++ b/src/pins/tang/clevis-decrypt-tang
-@@ -101,7 +101,7 @@ xfr="$(jose jwk exc -i '{"alg":"ECMR"}' -l- -r- <<< "$clt$eph")"
- 
- rec_url="$url/rec/$kid"
- ct="Content-Type: application/jwk+json"
--if ! rep="$(curl -sfg -X POST -H "$ct" --data-binary @- "$rec_url" <<< "$xfr")"; then
-+if ! rep="$(curl --connect-timeout 10 -sfg -X POST -H "$ct" --data-binary @- "$rec_url" <<< "$xfr")"; then
-     echo "Error communicating with server $url" >&2
-     exit 1
- fi
