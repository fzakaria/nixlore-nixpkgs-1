From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] kdePackages: Frameworks 6.8 -> 6.9
Date: Wed, 04 Dec 2024 21:20:18 +0000
Message-ID: <361878.patch.cf3c705a2ce0@nixpkgs.nixlore.dev>
In-Reply-To: <361878@nixpkgs.nixlore.dev>
References: <361878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361878/commits/cf3c705a2ce061aad7bc8a99029a032499822bc2
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../extra-cmake-modules/default.nix           |  11 -
 pkgs/kde/generated/sources/frameworks.json    | 432 +++++++++---------
 2 files changed, 216 insertions(+), 227 deletions(-)

diff --git a/pkgs/kde/frameworks/extra-cmake-modules/default.nix b/pkgs/kde/frameworks/extra-cmake-modules/default.nix
index 08b18f38672c..d0b5c09a101d 100644
--- a/pkgs/kde/frameworks/extra-cmake-modules/default.nix
+++ b/pkgs/kde/frameworks/extra-cmake-modules/default.nix
@@ -1,6 +1,5 @@
 {
   mkKdeDerivation,
-  fetchpatch,
   python3,
 }:
 mkKdeDerivation {
@@ -8,16 +7,6 @@ mkKdeDerivation {
 
   outputs = [ "out" ];
 
-  patches = [
-    # Cherry-pick fix for not finding libmount include path correctly
-    # Upstream PR: https://invent.kde.org/frameworks/extra-cmake-modules/-/merge_requests/486
-    # FIXME: remove in next update
-    (fetchpatch {
-      url = "https://invent.kde.org/frameworks/extra-cmake-modules/-/commit/1cc17521fefd7adb0631d24a03497bcf63b9512d.patch";
-      hash = "sha256-4NbhsVf14YuFHumbnXRgMcS3i/LZUDdrCWHrjHSjuo0=";
-    })
-  ];
-
   # Packages that have an Android APK (e.g. KWeather) require Python3 at build time.
   # See: https://invent.kde.org/frameworks/extra-cmake-modules/-/blob/v6.1.0/modules/ECMAddAndroidApk.cmake?ref_type=tags#L57
   propagatedNativeBuildInputs = [
diff --git a/pkgs/kde/generated/sources/frameworks.json b/pkgs/kde/generated/sources/frameworks.json
index a609999b7402..4340657a7d5e 100644
--- a/pkgs/kde/generated/sources/frameworks.json
+++ b/pkgs/kde/generated/sources/frameworks.json
@@ -1,362 +1,362 @@
 {
   "attica": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/attica-6.8.0.tar.xz",
-    "hash": "sha256-RDAKLQ7UZdmtsAI/rG1ns7Kb7CmaVP6j/zR32RGNH90="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/attica-6.9.0.tar.xz",
+    "hash": "sha256-hjWSyjfU+XvffjTfuPnxIIly+effo/omDqRy4SzRfBY="
   },
   "baloo": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/baloo-6.8.0.tar.xz",
-    "hash": "sha256-WaWWl+fSvsUNqoPeUmh3W953z5g1EnfQ9KxVEiNLrv0="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/baloo-6.9.0.tar.xz",
+    "hash": "sha256-0fTnWdFAdONlllIiB2yHU58h4k2Oh2i+fJ+WA4hTYNA="
   },
   "bluez-qt": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/bluez-qt-6.8.0.tar.xz",
-    "hash": "sha256-NxqJ98WpyI397rLcxtGtl7OXoj7BC9b86uCoNeB0DXY="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/bluez-qt-6.9.0.tar.xz",
+    "hash": "sha256-EG3relMbKrgQb0/B6mYdhFfLj/eTxDai67nxgnwCF8g="
   },
   "breeze-icons": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/breeze-icons-6.8.0.tar.xz",
-    "hash": "sha256-de4R/EQcJ1BOGZ42VpMpbtzUZfiQ22qryw3soKziLTo="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/breeze-icons-6.9.0.tar.xz",
+    "hash": "sha256-YY9jO6+wpaq6qT6qZzPf69bnkwPvHQqT3PJJGBiWvtk="
   },
   "extra-cmake-modules": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/extra-cmake-modules-6.8.0.tar.xz",
-    "hash": "sha256-/4oL9yKFvsF2jjrNj3xmWibVWhUn6W1z41eJ3J8ONHI="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/extra-cmake-modules-6.9.0.tar.xz",
+    "hash": "sha256-zsBrJeFm7bcaGpc2QcT1/DyHEt3j+z5jnbWGUVzBZC4="
   },
   "frameworkintegration": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/frameworkintegration-6.8.0.tar.xz",
-    "hash": "sha256-FBvFnf2yRskFAaSIy/ATufC7wcJ6ePLyV0QzlXbtrzc="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/frameworkintegration-6.9.0.tar.xz",
+    "hash": "sha256-ua+z2U3KGp5ATLGcmbrK5+TaaH4PFUueOWny+cOOnbg="
   },
   "kapidox": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/kapidox-6.8.0.tar.xz",
-    "hash": "sha256-RL24w9VRMOLkqPtndDKmVt3A8lTcu4MixQqcpKbTUlo="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/kapidox-6.9.0.tar.xz",
+    "hash": "sha256-eCHAYSZflabbcOrpjunlYCxeYBvWbD189s0PRYqQgzE="
   },
   "karchive": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/karchive-6.8.0.tar.xz",
-    "hash": "sha256-6QPrVLh1JYcn/VJLJInSpQGZc+J99nszu1b7qR5O7DQ="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/karchive-6.9.0.tar.xz",
+    "hash": "sha256-JGrY3StfuD3xywX/H9OTT4pSvpTRJDUPnmt8NCDpxHQ="
   },
   "kauth": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/kauth-6.8.0.tar.xz",
-    "hash": "sha256-u/g6OYcPdWqu+5r7005iHV/FMoDF63Dbm9Nn/FH4x0k="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/kauth-6.9.0.tar.xz",
+    "hash": "sha256-hM8VcpvSSKqdeMG/7PaBYXgtUhrBSptqW9rMKcvj3sY="
   },
   "kbookmarks": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/kbookmarks-6.8.0.tar.xz",
-    "hash": "sha256-DL0hXdG/L3wwU1bRNiw+sFhbDenhlb4SURD0sJ/KUBU="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/kbookmarks-6.9.0.tar.xz",
+    "hash": "sha256-kyI0vtv1pYh/I8YQAQyMcLNrXc5PTExddvR6ks6OV3o="
   },
   "kcalendarcore": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/kcalendarcore-6.8.0.tar.xz",
-    "hash": "sha256-zF/DwwSxF0cHRGiYKelLr4XGzk3CRZO5lY8d6JnIdBI="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/kcalendarcore-6.9.0.tar.xz",
+    "hash": "sha256-hhcn+VNo6XOcETX4nRegtJnaa3Dhbx7146VlIuWmQQw="
   },
   "kcmutils": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/kcmutils-6.8.0.tar.xz",
-    "hash": "sha256-+BBsg++FofybQYW4EmAEjr2KZM3wXI0Ccv+D1mZcscA="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/kcmutils-6.9.0.tar.xz",
+    "hash": "sha256-eb8qGKtOqOF1KxT1lkzkSQe1HhxfyNy2IMZv1f2zaic="
   },
   "kcodecs": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/kcodecs-6.8.0.tar.xz",
-    "hash": "sha256-lslTXG95VxzXFwNg3Atkoz1SnVnL2UV5NL/Az2z0sn8="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/kcodecs-6.9.0.tar.xz",
+    "hash": "sha256-yIpN70Vkp0a7imp8EnCUrpt+R+GlrST4f/tmQ9QrDLE="
   },
   "kcolorscheme": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/kcolorscheme-6.8.0.tar.xz",
-    "hash": "sha256-L9oHaFRpGdQn40qQSb9cXo/mGh1rfnbfSbtC4iwSNN0="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/kcolorscheme-6.9.0.tar.xz",
+    "hash": "sha256-cb6q4IspS16/JcUXSh1Vys3OXomR6RZ9FDpEi5V0KBo="
   },
   "kcompletion": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/kcompletion-6.8.0.tar.xz",
-    "hash": "sha256-ipFfQqSeAhyHKbQlp5kGgzSQybqhskrwHNT8gltYxGE="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/kcompletion-6.9.0.tar.xz",
+    "hash": "sha256-3M5BU/oTose4b1+yZBN3/tpYfkr0eKOTf7m8cnXbiRw="
   },
   "kconfig": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/kconfig-6.8.0.tar.xz",
-    "hash": "sha256-P488LvOEpSga5aORij48wr4BaOsUvs/aphcQZV2LFqw="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/kconfig-6.9.0.tar.xz",
+    "hash": "sha256-uLnfsLxbwPnEUWTgLJiN2KsQo0rqDICxlF/QsyZ6xvk="
   },
   "kconfigwidgets": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/kconfigwidgets-6.8.0.tar.xz",
-    "hash": "sha256-ncOoLx+zJ1Dm7PeKhjpDImow4vyt11Ue7HiGkW4ctPE="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/kconfigwidgets-6.9.0.tar.xz",
+    "hash": "sha256-yVaMvdkWmklqJikzg8xPfHnpSHH3apFG+xZ8PHWbBMo="
   },
   "kcontacts": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/kcontacts-6.8.0.tar.xz",
-    "hash": "sha256-RjgiYW8R2iNo+v7Y9x4cmK1HEDyJ2/qMiP5lpBrhUFE="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/kcontacts-6.9.0.tar.xz",
+    "hash": "sha256-xklGI72GbW9vmkL9DH/yvE2Yyo2Ut+aPhSmvCfMh/Jw="
   },
   "kcoreaddons": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/kcoreaddons-6.8.0.tar.xz",
-    "hash": "sha256-KJd/R4vl19X1ZQh2v3uAZnTtb8YJ1wPuoymoGfpK2Zw="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/kcoreaddons-6.9.0.tar.xz",
+    "hash": "sha256-nOee7v9iwN9Gvh2xdjA0Tpvuf2NlVEHmJpI9PU+Yb70="
   },
   "kcrash": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/kcrash-6.8.0.tar.xz",
-    "hash": "sha256-pwKUTIfJY07v1SKT9iU1UxRHPmxMJLRy7nhUy4xolX8="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/kcrash-6.9.0.tar.xz",
+    "hash": "sha256-qXNOSK1CW7QmKU8t5rre87SF/1ubsnO6Uf4srHqnpFY="
   },
   "kdav": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/kdav-6.8.0.tar.xz",
-    "hash": "sha256-2JXjttT/mRbRhexQ+UsIpwY2IC4oc5/MdHcuLs2SGCw="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/kdav-6.9.0.tar.xz",
+    "hash": "sha256-WsWBjom8noEZ8QpGvDyOVIeNtOmhLDoHSB3ryNU2y9M="
   },
   "kdbusaddons": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/kdbusaddons-6.8.0.tar.xz",
-    "hash": "sha256-bHYKDcNyrwovgltlV1v6vRlQx2wON/h94h1HzsjVi8c="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/kdbusaddons-6.9.0.tar.xz",
+    "hash": "sha256-MKCxj3AoMO4+mulPDZU7C/g189nINssiNm3kgGWjp0w="
   },
   "kdeclarative": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/kdeclarative-6.8.0.tar.xz",
-    "hash": "sha256-rUYQhce/wqxo8dwlLGZpWSYe+y/6gOeSPna3gccjNqE="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/kdeclarative-6.9.0.tar.xz",
+    "hash": "sha256-GiZt0qKRL/5jLkVdgjp2ydv7RJd8B4OLxE5FflvsmOs="
   },
   "kded": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/kded-6.8.0.tar.xz",
-    "hash": "sha256-UpJj+xqXqlWCji4MeBEYcAphId9Jrb7R7lboecjsUSE="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/kded-6.9.0.tar.xz",
+    "hash": "sha256-OddDQ9uQG4QZJEc470xtnosaMzEnjVX1eBGwFq2wKp8="
   },
   "kdesu": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/kdesu-6.8.0.tar.xz",
-    "hash": "sha256-DooAfEE/rKT6fiQ4KgGbrs/mtmB2ALpkEcdh57yVOY8="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/kdesu-6.9.0.tar.xz",
+    "hash": "sha256-GoSkYTce0JhOerIlyXToDl8a+3DfzldYKptnzbQO0bo="
   },
   "kdnssd": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/kdnssd-6.8.0.tar.xz",
-    "hash": "sha256-SdmskRrGQSFwszDIMUIERhCukPVxxgMYsi4ZfiiYlz4="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/kdnssd-6.9.0.tar.xz",
+    "hash": "sha256-UnxWWfRAl/vrU8K/M20qA1+/KFNfdJFmLGdYJZ4edlo="
   },
   "kdoctools": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/kdoctools-6.8.0.tar.xz",
-    "hash": "sha256-YGhj6G1qqRars+N2C3P+nbGDLB5BcnNJ0CzcjDq5a6c="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/kdoctools-6.9.0.tar.xz",
+    "hash": "sha256-bMQ/fbbfcDzeHG+7JN68+xHD348Xa+EBV34hWC0CCco="
   },
   "kfilemetadata": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/kfilemetadata-6.8.0.tar.xz",
-    "hash": "sha256-UEZrNpm74wF+2ww8sJRjpX4t07ZtYPX2ENnuOiHjSJQ="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/kfilemetadata-6.9.0.tar.xz",
+    "hash": "sha256-0XtpLqesDZuuyx3OOqEKVi2zqa5+ktwrncYETfoR3As="
   },
   "kglobalaccel": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/kglobalaccel-6.8.0.tar.xz",
-    "hash": "sha256-yqbYWwiGfLg38Ip4l5iERyTVOSMgGTeCqD4UE19ml4M="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/kglobalaccel-6.9.0.tar.xz",
+    "hash": "sha256-BhpQb1zO/mLF2Spu0Qm08B4UpMi9XUK2IsjIRH914f0="
   },
   "kguiaddons": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/kguiaddons-6.8.0.tar.xz",
-    "hash": "sha256-ac5pgDyNab280b7OvXW9SWqdHp6m5y1cb0pc/adqI4Y="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/kguiaddons-6.9.0.tar.xz",
+    "hash": "sha256-98MgvqX7D8wkfgThCS4ZIGoSmIUxEqh8ZQctM63IRoo="
   },
   "kholidays": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/kholidays-6.8.0.tar.xz",
-    "hash": "sha256-FiuK3kLegEFTgPZHaihfv6tbsnDzWw19E7qhw0pfsWQ="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/kholidays-6.9.0.tar.xz",
+    "hash": "sha256-tAnsy6v9ayl3GVPGoDduT34WwNUzbV/oO29reh94bgA="
   },
   "ki18n": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/ki18n-6.8.0.tar.xz",
-    "hash": "sha256-cdc6BY5SZ4l60/2CAnTkyO13Djwu7uyryAub6NTyho4="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/ki18n-6.9.0.tar.xz",
+    "hash": "sha256-c2rhDjqMXc7RVdM0f529kcNPSF10lYFfhfTWJGgaGGA="
   },
   "kiconthemes": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/kiconthemes-6.8.0.tar.xz",
-    "hash": "sha256-zF4RarvYEADSHYdfeeWGrwULMaF5M70gZLIQBDcUzao="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/kiconthemes-6.9.0.tar.xz",
+    "hash": "sha256-4k1LT4vQnW7dYeffsgMwFzUkUuroecEmAgCoHUi8mW4="
   },
   "kidletime": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/kidletime-6.8.0.tar.xz",
-    "hash": "sha256-UQFgWPrzklFep/WC0lxmar3fOO9mq/GHUCz0bF4R5BA="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/kidletime-6.9.0.tar.xz",
+    "hash": "sha256-4WZe8xRmDYST8zAGnEd9HIz7CXe+S584DY5yayaU0kI="
   },
   "kimageformats": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/kimageformats-6.8.0.tar.xz",
-    "hash": "sha256-2fJiZBzEfl8t0b3VbukuN5q0yzTUYN/IhP2ZElDXtBc="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/kimageformats-6.9.0.tar.xz",
+    "hash": "sha256-gxfc5mp3NkjFwA8KZ2FWxO5OcdfJhUCQDDG3twpQ9t8="
   },
   "kio": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/kio-6.8.0.tar.xz",
-    "hash": "sha256-y4rCWlMk6LYXgX/u/N93Oesg3DXc9ERLiGwdy7maVr4="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/kio-6.9.0.tar.xz",
+    "hash": "sha256-U2CWKwubwG0B+GiIyJbKWRzNLQvKebf1zENnpuMbNos="
   },
   "kirigami": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/kirigami-6.8.0.tar.xz",
-    "hash": "sha256-DguQrJa6SWMOLAHYl3vYxRyasYCDE/yI9g3heXAHQqI="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/kirigami-6.9.0.tar.xz",
+    "hash": "sha256-o0Kci89A4lLRGwpMNaQ8BDOpg16hszNYBwc3m3tcgsA="
   },
   "kitemmodels": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/kitemmodels-6.8.0.tar.xz",
-    "hash": "sha256-THraGyliGAOxZMMd42WNW9odXUzxAelzYoucL+GYI2U="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/kitemmodels-6.9.0.tar.xz",
+    "hash": "sha256-q02vwMqCGfpHiUOfWsoIpyusYNoLKQJnEGNq9+iLcyQ="
   },
   "kitemviews": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/kitemviews-6.8.0.tar.xz",
-    "hash": "sha256-62gx/b/tozKFAP8PP1ewkBwEz75zpac4N64LEbIpJa8="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/kitemviews-6.9.0.tar.xz",
+    "hash": "sha256-h0sH1CmdgSqI8ei1+ONWzpjCuCPlJ686cpCcosUOPPM="
   },
   "kjobwidgets": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/kjobwidgets-6.8.0.tar.xz",
-    "hash": "sha256-hvIwHdm+heYt7ml4df9acxhj2wgyM7SwxgSdq2SphQE="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/kjobwidgets-6.9.0.tar.xz",
+    "hash": "sha256-gYZ5eKOt1cJTnmrEz9FxGuRM61D0ZU9ZjF3QqwVVNxY="
   },
   "knewstuff": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/knewstuff-6.8.0.tar.xz",
-    "hash": "sha256-NhUFCfm3+h68k1FfxHRgGWKvHkcSy9RfsTYQrhvtRMo="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/knewstuff-6.9.0.tar.xz",
+    "hash": "sha256-rjc4UV0X7LVqK02xeioxfxs2dlGPw11GFjG8tvpGxOo="
   },
   "knotifications": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/knotifications-6.8.0.tar.xz",
-    "hash": "sha256-GznXfAJeBv0hxxYAD1EkaBCixettoqP3+zzl3oLM+K8="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/knotifications-6.9.0.tar.xz",
+    "hash": "sha256-Mz/hvRekqRjOptUf0FNci4jh+y5PgspzDQ+LSPDwQi8="
   },
   "knotifyconfig": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/knotifyconfig-6.8.0.tar.xz",
-    "hash": "sha256-yaMdb0VmsBzd12DehPXSlihxzQOHmTgXBC/CkWmTiL8="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/knotifyconfig-6.9.0.tar.xz",
+    "hash": "sha256-GbAwR35gn/V20tgIhnM68gm10NI4TdHRGHfLncOApIk="
   },
   "kpackage": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/kpackage-6.8.0.tar.xz",
-    "hash": "sha256-0y5vYUjZzZPzIaZSz6TTP98jSa8QGWQSROKE4dLA0rY="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/kpackage-6.9.0.tar.xz",
+    "hash": "sha256-YqdriWN4tLejklKPv7n/hCf5n3J/8n4qXgb+XL71Z6k="
   },
   "kparts": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/kparts-6.8.0.tar.xz",
-    "hash": "sha256-CiHSq/TEQGAV99Wr6+/sBJNXWEfqTsNOoj1T21JVsyc="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/kparts-6.9.0.tar.xz",
+    "hash": "sha256-r8nE6JezcaUViTQu0Fc4ib9Pq3m4G5ppUKRc2frt14g="
   },
   "kpeople": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/kpeople-6.8.0.tar.xz",
-    "hash": "sha256-2QmzyTlktqnS/Cn2P+AEBhrc5O8CXcbc/e0Up6a7lTA="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/kpeople-6.9.0.tar.xz",
+    "hash": "sha256-J+5bX4ZdMJN0pT1Aht7hTPTgL5ndmub65xp+PgKtdCI="
   },
   "kplotting": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/kplotting-6.8.0.tar.xz",
-    "hash": "sha256-c2yV93YcoGJYXtK1tyZWubtqXnBlSMvZ8H2k9iyPuos="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/kplotting-6.9.0.tar.xz",
+    "hash": "sha256-XhiD0QfeFszXonMjxVdbsewv7CLETJwxmbPeiF9cGPQ="
   },
   "kpty": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/kpty-6.8.0.tar.xz",
-    "hash": "sha256-+8fzkKC4OXpRY/FrFAwGYsmU9hSgX35aUWFJPDy8PjY="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/kpty-6.9.0.tar.xz",
+    "hash": "sha256-U1GwFYWt/plUJW2Td/5dluDJQ6qu63g1eiOPmEMEoj0="
   },
   "kquickcharts": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/kquickcharts-6.8.0.tar.xz",
-    "hash": "sha256-NugREaf67SCDYnRvhmRu0QTj4xShgukofPLSFPJhAjk="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/kquickcharts-6.9.0.tar.xz",
+    "hash": "sha256-3xfDNq64heDVM5Fr9SEZEOTwhE+LzItFQj3ZoKAoOe8="
   },
   "krunner": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/krunner-6.8.0.tar.xz",
-    "hash": "sha256-RigsSTTfvC0l33Cwu/ZRgsMNjDnCGjp0n+VmHjs0w/s="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/krunner-6.9.0.tar.xz",
+    "hash": "sha256-60pe5zC41TZB2LCL3rjUuwZbGbbeP6KuklBDaCLwDYw="
   },
   "kservice": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/kservice-6.8.0.tar.xz",
-    "hash": "sha256-Iwls8j7j8mJgnAk/NskME5NQ6rHRMhMuC/wCrYuBgSg="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/kservice-6.9.0.tar.xz",
+    "hash": "sha256-9P9XT0IrJ1dfBMdJFpQWLGHH20rZI1ZUCPojuafpZ18="
   },
   "kstatusnotifieritem": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/kstatusnotifieritem-6.8.0.tar.xz",
-    "hash": "sha256-bk/4G4DXhC0qEOe3WOSXs3JPxU6jptpvCb7oBjZDmDI="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/kstatusnotifieritem-6.9.0.tar.xz",
+    "hash": "sha256-cwiiYVpgakTT6mU5JeNM+AOp9PTOo2NCclAk/O5jwIM="
   },
   "ksvg": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/ksvg-6.8.0.tar.xz",
-    "hash": "sha256-/mWwhS10rHO6S1l/41LpG/dM9h//+ARqG9URyKhQhOM="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/ksvg-6.9.0.tar.xz",
+    "hash": "sha256-zNc24DKkCJ4dGy+Cm1VAf/0zOhg/jMoa1BGE5ouevNY="
   },
   "ktexteditor": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/ktexteditor-6.8.0.tar.xz",
-    "hash": "sha256-alirdMTv3fMWEXToYNIRQmRUEi6ESyX8Je9igqHnonA="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/ktexteditor-6.9.0.tar.xz",
+    "hash": "sha256-GxZg3GoH8h2Z/lSVlR8l8en2HbY/j1C8L2EEgrwVs8o="
   },
   "ktexttemplate": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/ktexttemplate-6.8.0.tar.xz",
-    "hash": "sha256-OoPa+0B1rwuwFVVqZCBQlPzKK6xbn7De5hTq/yUqBBI="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/ktexttemplate-6.9.0.tar.xz",
+    "hash": "sha256-TF9sce4YlShal+EymmDGoNxfispIdZcPS990QvIRyKk="
   },
   "ktextwidgets": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/ktextwidgets-6.8.0.tar.xz",
-    "hash": "sha256-XR0uMhM8v3frYNJE3PT9EMKFVeONpTdsAjtGK5tosrg="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/ktextwidgets-6.9.0.tar.xz",
+    "hash": "sha256-2pZsbgHPsxJewxpNIUk3KhnRSBRBhp7On87ztwuzUU0="
   },
   "kunitconversion": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/kunitconversion-6.8.0.tar.xz",
-    "hash": "sha256-5iBUeIHmNcyKqXcabsqal6bLQJJawHXTPvd0T6zB2VQ="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/kunitconversion-6.9.0.tar.xz",
+    "hash": "sha256-6lesb6DMwi28vPhwV8q8gTp/eyWlz6Q0mCnQDhNL/Rw="
   },
   "kuserfeedback": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/kuserfeedback-6.8.0.tar.xz",
-    "hash": "sha256-fp3FceNeJjT9Q9QqRobJIQl4KPulVD1KegHvf5udrbU="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/kuserfeedback-6.9.0.tar.xz",
+    "hash": "sha256-0SvsDAOW9YlCOneoqOPI5/3I6cuI7G6zWtl4oxJ65eg="
   },
   "kwallet": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/kwallet-6.8.0.tar.xz",
-    "hash": "sha256-4LUxHYjZLKW95MJK6HXcOk/GfpMZ0N4qSeJdBEYehig="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/kwallet-6.9.0.tar.xz",
+    "hash": "sha256-UjEeZWRFv24Wyu1RRomLLSMwncw1v9HOTJHAu9BAU3w="
   },
   "kwidgetsaddons": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/kwidgetsaddons-6.8.0.tar.xz",
-    "hash": "sha256-z4Zm7A8Kcg/qtkHqPhla8UBqQAgNEY0c9P+vEjxvqwg="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/kwidgetsaddons-6.9.0.tar.xz",
+    "hash": "sha256-vafVzvMQrTuOCqmszzGcM0nit8vq1nO9JaOa9ZN4ekg="
   },
   "kwindowsystem": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/kwindowsystem-6.8.0.tar.xz",
-    "hash": "sha256-e0xSDnnC6xD5ih17TXVjPukNGHOvut+fYHUeZ7wOJDY="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/kwindowsystem-6.9.0.tar.xz",
+    "hash": "sha256-mw+W+wBz97qJeIzVoQ+6b5YM6obrorAzNvpuMJ5eh1s="
   },
   "kxmlgui": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/kxmlgui-6.8.0.tar.xz",
-    "hash": "sha256-mX8xCkbsLBUwEPxZZ3UzkKmbxQYh0Z+SZIgWQXLFH8w="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/kxmlgui-6.9.0.tar.xz",
+    "hash": "sha256-OSAlkseP5yKQPClciRoLWN0EEZM0YUEgAPVifLv6fYg="
   },
   "modemmanager-qt": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/modemmanager-qt-6.8.0.tar.xz",
-    "hash": "sha256-CiLuylr897QgWbvfUGkk8lutFN9zfIhPqP0+J146Fxs="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/modemmanager-qt-6.9.0.tar.xz",
+    "hash": "sha256-39BgDZyT/tIp7Z4ATMoAGAz/8O0Qwb/U6yTYicLx0FY="
   },
   "networkmanager-qt": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/networkmanager-qt-6.8.0.tar.xz",
-    "hash": "sha256-FYeSUe8aXohGW3j49Z4r49HylpTFyRUfoNVC6niUl2c="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/networkmanager-qt-6.9.0.tar.xz",
+    "hash": "sha256-l9i1P2+HDnfpWvl2ka8eRjZzunsFRh6RwmqYAfOktFs="
   },
   "prison": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/prison-6.8.0.tar.xz",
-    "hash": "sha256-uue1p2xG4ri3yBwaqvIHIdBQz99IKR0rzGb1dZCy3rM="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/prison-6.9.0.tar.xz",
+    "hash": "sha256-6EE1RzdWp7bN/LwCa0ZBEtwCwVhVDsMUmzCOBlp5hEM="
   },
   "purpose": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/purpose-6.8.0.tar.xz",
-    "hash": "sha256-fugYJlElHIKAp99iiNP2JXadzYtKbU/ufv5WmVQ18Go="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/purpose-6.9.0.tar.xz",
+    "hash": "sha256-FwmjHURue+QyF5t/zS7ibo47n94KOas1V4NWQ4c65Vg="
   },
   "qqc2-desktop-style": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/qqc2-desktop-style-6.8.0.tar.xz",
-    "hash": "sha256-6WkvANebljvcrnFsqrlkwlNHUMhdf+AvznqQgAPrTaM="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/qqc2-desktop-style-6.9.0.tar.xz",
+    "hash": "sha256-PpwGmOezkrERDAFtYyvOIbMvgeZa39ooW20B1tbrRGk="
   },
   "solid": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/solid-6.8.0.tar.xz",
-    "hash": "sha256-rOUUX1nbVIvPQjy2tw/YcP77o38HpkkWQ5SoArPKeUE="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/solid-6.9.0.tar.xz",
+    "hash": "sha256-jbJUBJhpeEfuf5Ov5MMHMg8s/uJvvfygEzv4ys/qQvU="
   },
   "sonnet": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/sonnet-6.8.0.tar.xz",
-    "hash": "sha256-xCG0YCFPOiWEKryyYFJRudqJtimtk2Fg051KpQJAVjY="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/sonnet-6.9.0.tar.xz",
+    "hash": "sha256-FY84r0WWduz39du+OQFOv5v64pVXyhScHW/1V1ptYA0="
   },
   "syndication": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/syndication-6.8.0.tar.xz",
-    "hash": "sha256-v84kBvpM+D8ikRwc19uvwleLYV+EM2i1UGm4/2MOK6k="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/syndication-6.9.0.tar.xz",
+    "hash": "sha256-ZCZCxMB/2gvGMUywhgI3CxbCkPNEY9L0TUTw5aa/scI="
   },
   "syntax-highlighting": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/syntax-highlighting-6.8.0.tar.xz",
-    "hash": "sha256-7Tx9PZLBVNmvOaGro5FmsH5kEcGMMQARYgjzpEI7Elc="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/syntax-highlighting-6.9.0.tar.xz",
+    "hash": "sha256-1v0HAg7leRdRehwDvfNuZhsIPIRVxInPlK13qQ7CnHA="
   },
   "threadweaver": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/frameworks/6.8/threadweaver-6.8.0.tar.xz",
-    "hash": "sha256-iGTdMLelX3UcG6gavaeJo5NJZL4YuhyOaU4rxIdov94="
+    "version": "6.9.0",
+    "url": "mirror://kde/stable/frameworks/6.9/threadweaver-6.9.0.tar.xz",
+    "hash": "sha256-0kkYHSGqia1vUQjbOxiMJclBXJg0EQ+NFfa6st85wZA="
   }
 }
\ No newline at end of file
