From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keyguard: 1.7.6 -> 1.10.0
Date: Mon, 17 Feb 2025 06:35:35 +0000
Message-ID: <382757.patch.000c867d5c43@nixpkgs.nixlore.dev>
In-Reply-To: <382757@nixpkgs.nixlore.dev>
References: <382757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382757/commits/000c867d5c43a7e4de4c1fb6af29f59384ea0f50
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keyguard/deps.json   | 752 ++++++++++++++-------------
 pkgs/by-name/ke/keyguard/package.nix |   6 +-
 2 files changed, 396 insertions(+), 362 deletions(-)

diff --git a/pkgs/by-name/ke/keyguard/deps.json b/pkgs/by-name/ke/keyguard/deps.json
index c91eb0ffbcbc..14c9cbcb90b6 100644
--- a/pkgs/by-name/ke/keyguard/deps.json
+++ b/pkgs/by-name/ke/keyguard/deps.json
@@ -66,9 +66,9 @@
    "module": "sha256-qLF1E5SeXbbJYBwwvhnflTdi3Yd1EvHiz8+ugdJECUQ=",
    "pom": "sha256-D5U3BlmBQNnYc1zdWusfo1kz9OLzHAvz64GgU6TIwaU="
   },
-  "androidx/autofill#autofill/1.3.0-beta01": {
-   "module": "sha256-VFHhsAgBaOJG7jVICY7iuEIqAHJ0GbNNw/NpDAO0Yn4=",
-   "pom": "sha256-oVX2W6cA2yGiyIHd/g99z4WnMUcoeSPETvC51N2WZWg="
+  "androidx/autofill#autofill/1.3.0-rc01": {
+   "module": "sha256-Kf1Vl4YLp2IBn/uAQ5nCuP43honTghgIO5KoWz/Oc+k=",
+   "pom": "sha256-gPqyISYXJ1VT1TbAEeSiBMTM9ZSkcP/FT7DTn7JHsf8="
   },
   "androidx/baselineprofile#androidx.baselineprofile.gradle.plugin/1.3.3": {
    "pom": "sha256-ZYnvXw+bO8zqaMR+RNqnvYR0dmDhZxBQj1Wrsj3TJJo="
@@ -407,6 +407,26 @@
    "module": "sha256-j/zkbU7vBjgRG1p2OZU0DefJ8njh/0yMTHztKC/Hr7A=",
    "pom": "sha256-JWS0Ny50q0tI/7OMhQHvj2fsMt8fpFftHLGI3E0sauw="
   },
+  "androidx/datastore#datastore-preferences-android/1.1.2": {
+   "module": "sha256-MsSnUtsEh9ZlrStbcJutbn4gpiKloaFKLGRWRAqX0vc=",
+   "pom": "sha256-YO4pzQg81YDZ5zdGmQSh1xCYPS64RmAIBp/u2F6JkYM="
+  },
+  "androidx/datastore#datastore-preferences-core-jvm/1.1.2": {
+   "module": "sha256-y+lM2ieu7gSdoUEMNJeowIEsLOYOsMnVu+ViYmWjABc=",
+   "pom": "sha256-9FS6f4A+jy2Hsf4RTj/WVmpE/L0KsMmPwQ32CB9WhlI="
+  },
+  "androidx/datastore#datastore-preferences-core/1.1.2": {
+   "module": "sha256-8nrF7gGe8k0mKb5GEIrEPvRo28UtxUJzFY2psVJKGfE=",
+   "pom": "sha256-+SGbH93N3cT+2cz762bJlMjdA1G+6CYefgPC+EANeYc="
+  },
+  "androidx/datastore#datastore-preferences/1.1.1": {
+   "module": "sha256-Cd1FIcTeV/DJYCZM6QZbcCEGU6TlMfl5B8ZWRFrdTdE=",
+   "pom": "sha256-seCFBuNCMKIBsLZxA7qHirXL2fOns1z+KaiQoMHVQ24="
+  },
+  "androidx/datastore#datastore-preferences/1.1.2": {
+   "module": "sha256-0J/kRp5912wdU3u7UwLBQxdmkr2kuc6QK3HmqFcP3RY=",
+   "pom": "sha256-3SP3vc4oBvOuTAZ5Ujl8dz8kxJTvetLc5Si1KK0ylrc="
+  },
   "androidx/datastore#datastore/1.1.2": {
    "module": "sha256-3X18MDwbrGmfCc0QQbCCOwqixpi40tG4Lem3D69UKz4=",
    "pom": "sha256-aP1Cm2XxJAKs6DKbrNFHlQTTuluVuHRIi4NmcpbnS6w="
@@ -1018,8 +1038,8 @@
   "com/google/firebase#firebase-annotations/16.2.0": {
    "pom": "sha256-CFsRHeSXHLO5OP+QAMyAeQEE/WmlE0doTftybmnoUko="
   },
-  "com/google/firebase#firebase-bom/33.8.0": {
-   "pom": "sha256-5rdkiyH4WXSbvvlBzppktI1rjAvsLkJwJwmaOpLWqSc="
+  "com/google/firebase#firebase-bom/33.9.0": {
+   "pom": "sha256-FLXkcs3kKzXIAVKfc4iWBtEyD3fE6P6qtBROSkbytLs="
   },
   "com/google/firebase#firebase-common-ktx/21.0.0": {
    "pom": "sha256-wn7MtIuViBFtb9MvRle8Wd+FUAJDIpNVjbuX6YeK3rg="
@@ -1036,14 +1056,15 @@
   "com/google/firebase#firebase-config-interop/16.0.1": {
    "pom": "sha256-IhBbGLF3a2JCIqQUmw1LfnFAYePSh3gxfy15i/n1yHo="
   },
-  "com/google/firebase#firebase-crashlytics-buildtools/3.0.2": {
-   "jar": "sha256-5DRW2IKRgTF4aeAQ0nuNzj43UkqbQRtf2HC2LdofhWs=",
-   "pom": "sha256-alcN1sil+wX8hgndFhj4shNR3GCiKWJPF9QqELgtW7s="
+  "com/google/firebase#firebase-crashlytics-buildtools/3.0.3": {
+   "jar": "sha256-lTtvOUIoP4MyzBelm8omSepJ0U4AcvLB8Bdi666981c=",
+   "module": "sha256-Vg0/SkmSvv7kiljgsGputgcIE8FDxmbCt/q37cMPwQc=",
+   "pom": "sha256-zycY4U+tJ2fL6JTfCetGZlsIMRY6ZqLz2Z4F//cIiMg="
   },
-  "com/google/firebase#firebase-crashlytics-gradle/3.0.2": {
-   "jar": "sha256-qGmlI0/mVonibRFYQFq6f38rwPNrQdZ934/KKEI5Jqg=",
-   "module": "sha256-/vKMVYn+7ogZWmq5SylhBAL4dVQRoTUXbdXZSASY7gQ=",
-   "pom": "sha256-1N7+UvJE/0C7+enGSoroyoocJs3y5lZ1fAY1CuUgeI4="
+  "com/google/firebase#firebase-crashlytics-gradle/3.0.3": {
+   "jar": "sha256-hp3oxsIg3ZpeJ1qURvUzteY2KBMEQypmtBo9vWTaArc=",
+   "module": "sha256-ROCgO216mnM9PDsOdJImb3JFw0k+TB2QHi2GrattHIQ=",
+   "pom": "sha256-OAu863wJGTNBnGzVU9q9EQjm0PjhE/OoWXQSIOsURvU="
   },
   "com/google/firebase#firebase-crashlytics-ktx/19.4.0": {
    "pom": "sha256-FGVrNRi1pBvDQNxcGRYj7iL9NjTzHtUL3oMAclzGiWI="
@@ -1078,8 +1099,8 @@
   "com/google/firebase#firebase-sessions/2.0.8": {
    "pom": "sha256-aGjh9P34PpNV3CdInK3p6cg4uAoCzOnAC93ZXAR7TQY="
   },
-  "com/google/firebase/crashlytics#com.google.firebase.crashlytics.gradle.plugin/3.0.2": {
-   "pom": "sha256-T51Vb0qwfPielD9NqD+p8nW4v02PZEKrG15fuwm5qdw="
+  "com/google/firebase/crashlytics#com.google.firebase.crashlytics.gradle.plugin/3.0.3": {
+   "pom": "sha256-+RoUEI3EikQQ3cppuvFBMnWH6L0MKUs89fxEjnegrX4="
   },
   "com/google/gms#google-services/4.4.2": {
    "jar": "sha256-M6xbjCDHycyB6JjZ9Ncvjl8Xo1UFGCaDzYFexpOS7I0=",
@@ -1143,8 +1164,8 @@
    "jar": "sha256-05mSkYVd5JXJTHQ3YbirUXbP6r4oGlqw2OjUUyb9cD4=",
    "pom": "sha256-r97W5qaQ+/OtSuZa2jl/CpCl9jCzA9G3QbnJeSb91N4="
   },
-  "com/google/devtools/ksp#com.google.devtools.ksp.gradle.plugin/2.1.0-1.0.29": {
-   "pom": "sha256-BU0VQVgnkIeWCnbSwDxUzpIGoyxkR1bQAcHUSJaVzCc="
+  "com/google/devtools/ksp#com.google.devtools.ksp.gradle.plugin/2.1.10-1.0.29": {
+   "pom": "sha256-qgsn7cVev2RuPhYSjnUibP0E5YA1iHYz7boHlwb+bdk="
   },
   "nl/littlerobots/version-catalog-update#nl.littlerobots.version-catalog-update.gradle.plugin/0.8.5": {
    "pom": "sha256-a+z8hpHftExSYVqCqWeS8TQBpXXleMkBkR1/qjMPgoo="
@@ -1276,26 +1297,26 @@
    "jar": "sha256-oTtziWVUtI5L702KRjDqfpQBSaxMrcysBpFGORRlSeo=",
    "pom": "sha256-724nWZiUO5b1imSWQIUyDxAxdNYJ7GakqUnmASPHmPU="
   },
-  "org/jetbrains/kotlin/android#org.jetbrains.kotlin.android.gradle.plugin/2.1.0": {
-   "pom": "sha256-luAHs+yyLMbZYX5BRIRTn+W3eyjmZZyMkWtP3fiWHO0="
+  "org/jetbrains/kotlin/android#org.jetbrains.kotlin.android.gradle.plugin/2.1.10": {
+   "pom": "sha256-yw5ArwykJwJ/x3eFK+4+A/0aVxAAd5xeUoRB5hzQrzY="
   },
-  "org/jetbrains/kotlin/jvm#org.jetbrains.kotlin.jvm.gradle.plugin/2.1.0": {
-   "pom": "sha256-34Am3KhO2+5YCGMHtyvRy1jMSyMkmJ2DLiIBmX5cX/c="
+  "org/jetbrains/kotlin/jvm#org.jetbrains.kotlin.jvm.gradle.plugin/2.1.10": {
+   "pom": "sha256-KoiNElh3d5C3j7zg6xTZUFBwv1uLzKS7YB4s6/pCPtA="
   },
-  "org/jetbrains/kotlin/kapt#org.jetbrains.kotlin.kapt.gradle.plugin/2.1.0": {
-   "pom": "sha256-g0flwQwPgYGD5BnaPpig6DZ5td01jQfQBJX+83f/adE="
+  "org/jetbrains/kotlin/kapt#org.jetbrains.kotlin.kapt.gradle.plugin/2.1.10": {
+   "pom": "sha256-HzOk8LbO3qaMYhC518PU/t7EGF2dUIqsqs0933q2Ti8="
   },
-  "org/jetbrains/kotlin/multiplatform#org.jetbrains.kotlin.multiplatform.gradle.plugin/2.1.0": {
-   "pom": "sha256-0L57WXe+1wMntGAk1AHRXKocqAvxHMPZSuRBWcL8K9M="
+  "org/jetbrains/kotlin/multiplatform#org.jetbrains.kotlin.multiplatform.gradle.plugin/2.1.10": {
+   "pom": "sha256-xbstrGTXeWR5jlgCBl3v2ypbT+yCJy8gJVDSoDc8Xhg="
   },
-  "org/jetbrains/kotlin/plugin/compose#org.jetbrains.kotlin.plugin.compose.gradle.plugin/2.1.0": {
-   "pom": "sha256-/nj6Yu+/DInr70uwaVqyGfQdgC6FSq/g/txWGxvEoNc="
+  "org/jetbrains/kotlin/plugin/compose#org.jetbrains.kotlin.plugin.compose.gradle.plugin/2.1.10": {
+   "pom": "sha256-8G7X8pmuV0NmJ4GT8tm/5eIc20b2WdZZJJJEaarhD9w="
   },
-  "org/jetbrains/kotlin/plugin/parcelize#org.jetbrains.kotlin.plugin.parcelize.gradle.plugin/2.1.0": {
-   "pom": "sha256-jWOqFUfcT8jVTYFCf821s9LjE55pSrqoplTyk1SJVQY="
+  "org/jetbrains/kotlin/plugin/parcelize#org.jetbrains.kotlin.plugin.parcelize.gradle.plugin/2.1.10": {
+   "pom": "sha256-mFhJxzwtjE7x7+CXbZBP+dtPNPwuK4y4qTxRCRgoVYI="
   },
-  "org/jetbrains/kotlin/plugin/serialization#org.jetbrains.kotlin.plugin.serialization.gradle.plugin/2.1.0": {
-   "pom": "sha256-DhNlO2nJN6z/dPLQdvUvCVhVJzp0+5L6H7q/w4rAeKo="
+  "org/jetbrains/kotlin/plugin/serialization#org.jetbrains.kotlin.plugin.serialization.gradle.plugin/2.1.10": {
+   "pom": "sha256-SSLzw75T148hRtYUcohJ2EMEk8mmzHQKyAlXFjECWOE="
   },
   "org/jetbrains/kotlinx#kotlinx-coroutines-bom/1.6.4": {
    "pom": "sha256-qyYUhV+6ZqqKQlFNvj1aiEMV/+HtY/WTLnEKgAYkXOE="
@@ -1626,32 +1647,32 @@
    "jar": "sha256-8d0j+K40qOkTZnI5kerQ1kmdGj6RY85VDCALAtdqhys=",
    "pom": "sha256-JlupWajhPDoGEz8EtTkWnBAY2v/U0z9TxFOrTLOG9XA="
   },
-  "com/google/devtools/ksp#com.google.devtools.ksp.gradle.plugin/2.1.0-1.0.29": {
-   "pom": "sha256-BU0VQVgnkIeWCnbSwDxUzpIGoyxkR1bQAcHUSJaVzCc="
+  "com/google/devtools/ksp#com.google.devtools.ksp.gradle.plugin/2.1.10-1.0.29": {
+   "pom": "sha256-qgsn7cVev2RuPhYSjnUibP0E5YA1iHYz7boHlwb+bdk="
   },
   "com/google/devtools/ksp#symbol-processing-api/1.9.23-1.0.19": {
    "jar": "sha256-vuN5tEleLbL6L56WQysQzr9WCo5udUnVen8oIst6Jfw=",
    "module": "sha256-aT0JqlhIGPS2yK2oI6VLDLK8sITgWgX+WqaA9YlD9G4=",
    "pom": "sha256-Oup3dI9mum/DvGrSjD07+lnt9jMyAYlGCrcIWx88KXM="
   },
-  "com/google/devtools/ksp#symbol-processing-api/2.1.0-1.0.29": {
-   "jar": "sha256-NeEm0K95FkHfvLUQLu03RLwfWzjOcNanBG6PW7prmY0=",
-   "module": "sha256-p+7FcqyS8KYHpU9uvO11p8bfI0gXUXChK2UkF6xriWA=",
-   "pom": "sha256-4XP9hfhOAeTJ/bAVN23RCwYIocT8B5i4ff4skUzcTBM="
+  "com/google/devtools/ksp#symbol-processing-api/2.1.10-1.0.29": {
+   "jar": "sha256-6EUYPUXORltndjxrnrLvjDjeWxiJvnqUAGsTyNiXAlo=",
+   "module": "sha256-wXsVyLTpPlCbY7JlCuVD2ShKC2mVo30dbEC3mpCRkAk=",
+   "pom": "sha256-gS90H2/AbyvUC0v3eJ7mDhHvgf+3UIS2J5TysdNzruI="
   },
-  "com/google/devtools/ksp#symbol-processing-common-deps/2.1.0-1.0.29": {
-   "jar": "sha256-p0/w6SL7pbJ8185JAlyepNc/gk0qOsDCaXs5vBLam5I=",
-   "module": "sha256-Z0Cl72/Gvh7qhZvME+/pdWW1CbfVZ3u3ZATSiydVrzA=",
-   "pom": "sha256-VzlhpHL9uyGlcI0Lz5YWnC6+d5HR5L220qZcc03DzcQ="
+  "com/google/devtools/ksp#symbol-processing-common-deps/2.1.10-1.0.29": {
+   "jar": "sha256-J5VI93U9YcbbHLtUPvh2G6YGRDayXmw2d/g3uDaWZXg=",
+   "module": "sha256-dTlGy5+fo33oSYwawYEz80EUc8kJDTJGN3cx1F34Iao=",
+   "pom": "sha256-eY9f6QjZZnzoc35/Gnkt0zJJz3GO2mi15qz7Lh9ucvY="
   },
-  "com/google/devtools/ksp#symbol-processing-gradle-plugin/2.1.0-1.0.29": {
-   "jar": "sha256-1o1ambzidbr66xCESLmtRzsbBiVksR8a1lvQtbOUK5I=",
-   "module": "sha256-9G+kM1qPesPDUdjij5PNIlMHE3i4G63ja7oRNCX/P0c=",
-   "pom": "sha256-eOxiWrB3JE4sXUgp9VdOXGAXeplIMTkk9NVjUYFNsec="
+  "com/google/devtools/ksp#symbol-processing-gradle-plugin/2.1.10-1.0.29": {
+   "jar": "sha256-dzdXtNy7kAA1lTZhy/uratBLpfh7O1Nn3IEYK9JN0K0=",
+   "module": "sha256-UfxFRsIJoztyCbNUfKzp9dHNBgA2K4AtyaEV5Dosk3s=",
+   "pom": "sha256-AaPcEHSlVLhtnSrfGolqTM5Jj/tBmdbFPKsfUoXgMlU="
   },
-  "com/google/devtools/ksp#symbol-processing/2.1.0-1.0.29": {
-   "jar": "sha256-cVCpzPTm1ydoAjZL411qKcKrusZHfnmuGe8OW2Go0no=",
-   "pom": "sha256-UNCo98Jnr+zMasQAgKNPFRt4i5FFAwKtLDcAOPMO9oY="
+  "com/google/devtools/ksp#symbol-processing/2.1.10-1.0.29": {
+   "jar": "sha256-VsQahZXQVhdwynqg3H3goJW2VbgpKl4asCzH3tRyfP0=",
+   "pom": "sha256-IBII0TNIq+I7x7YZTggbQnBWz4yYqQesv2SXfzA52/c="
   },
   "com/google/errorprone#error_prone_annotations/2.11.0": {
    "pom": "sha256-AmHKAfLS6awq4uznXULFYyOzhfspS2vJQ/Yu9Okt3wg="
@@ -1881,15 +1902,19 @@
    "module": "sha256-YH4iD/ghW5Kdgpu/VPMyiU8UWbTXlZea6vy8wc6lTPM=",
    "pom": "sha256-fHNwQKlBlSLnxQzAJ0FqcP58dinlKyGZNa3mtBGcfTg="
   },
+  "com/squareup/okio#okio-jvm/3.10.2": {
+   "jar": "sha256-/Qp+dsZzHwDpILe8EcBdgjqTIEVDGt1Ujgld4CCmnt4=",
+   "module": "sha256-p4CkJMVx4odVASiuADMjVibf/iFsuNs7ICRkmWrZaPA=",
+   "pom": "sha256-AP000Iv0YxNiofVSLKpXyuKMosfpOS76My72Vs/anUM="
+  },
   "com/squareup/okio#okio-jvm/3.6.0": {
    "jar": "sha256-Z1Q/Bzb8QirpJ+0OUEuYvF4mn9oNNQBXkzfLcT2ihBI=",
    "module": "sha256-scIZnhwMyWnvYcu+SvLsr5sGQRvd4By69vyRNN/gToo=",
    "pom": "sha256-YbTXxRWgiU/62SX9cFJiDBQlqGQz/TURO1+rDeiQpX8="
   },
-  "com/squareup/okio#okio-jvm/3.9.1": {
-   "jar": "sha256-/m/pE3j5v6ewjDhkgozkGABc8orMoS6IR+tlxWXDdQA=",
-   "module": "sha256-sK+pGSxC18Rj3jjWMlk2xpAdnjtxSXNf/RihHfMQNKs=",
-   "pom": "sha256-VXZInO8kBTNoAPxt6VhUU18zVxpO/lpa0OybmwkNIdU="
+  "com/squareup/okio#okio/3.10.2": {
+   "module": "sha256-P94fn79yxsMm1eiktTL0/Z/aLdDLFEK8pODHl9FBI4c=",
+   "pom": "sha256-7lbAIUoPqfER2nExxVDo3ICvDL9WCVbBzNosZtdQa0E="
   },
   "com/squareup/okio#okio/3.6.0": {
    "module": "sha256-akesUDZOZZhFlAH7hvm2z832N7mzowRbHMM8v0xAghg=",
@@ -1935,13 +1960,13 @@
   "com/sun/xml/fastinfoset#fastinfoset-project/1.2.16": {
    "pom": "sha256-kFgkJa3B9AtBNi2vuVFzkxIlrKpeeWINXmvVL2Rikro="
   },
-  "com/yubico/yubikit#android/2.7.0": {
-   "module": "sha256-rv+9UW5DLJEIR7Q2IHq8ePSCqTTt0aGHAQFtODnHIZY=",
-   "pom": "sha256-77qTRBp2cecTZnUh5n4LRj22gYH5iJVd162/uroqRTs="
+  "com/yubico/yubikit#android/2.8.0": {
+   "module": "sha256-SptS5bP/1ieAdxmTYO2Lr4Le8ssEghOuH2Uj7Ts64QA=",
+   "pom": "sha256-GRhZ49RMuNFrEpRXT77NHXpAnTz0H656yd7X/t2x980="
   },
-  "com/yubico/yubikit#core/2.7.0": {
-   "module": "sha256-KdLgim0KxXhVZ2dbv9M9Wz8uPwz9w7XOFQHHP/j6IUg=",
-   "pom": "sha256-6Et7T4n8f688ClD/aSXmMwcrm4ZJmoMLJCJWNNqTMcQ="
+  "com/yubico/yubikit#core/2.8.0": {
+   "module": "sha256-wJ6AlEsG6VQyD7bf8zW4zdPtMh/QNqwCJGeDo6SdATY=",
+   "pom": "sha256-fxYmcf7YzJqfWm8++GqxwL7VqWrz0zD6GKGjbydWxR0="
   },
   "commons-codec#commons-codec/1.10": {
    "pom": "sha256-vbjbcBLREqbj6o/bfFELMA2Z7/CBnSfd26nEM5fqTPs="
@@ -1950,9 +1975,9 @@
    "jar": "sha256-5ZnVMY6Xqkj0ITaikn5t+k6Igd/w5sjjEJ3bv/Ude30=",
    "pom": "sha256-wecUDR3qj981KLwePFRErAtUEpcxH0X5gGwhPsPumhA="
   },
-  "commons-codec#commons-codec/1.17.2": {
-   "jar": "sha256-QUgzJyhJDO8Ssp2sTDhfRpgvBChRMsb6Ua1yZ9fceos=",
-   "pom": "sha256-4kAvuaYGA4TzK9T8aQKxBr/3r8e5UpuDGoUMrKqjJG4="
+  "commons-codec#commons-codec/1.18.0": {
+   "jar": "sha256-ugBfMEzvkqPe3iSjitWsm4r8zw2PdYOdbBM4Y0z39uQ=",
+   "pom": "sha256-dLkW2ksDhMYZ5t1MGN7+iqQ4f3lSBSU8+0u7L0WM3c4="
   },
   "commons-io#commons-io/2.13.0": {
    "jar": "sha256-Zx6qOWiNrC/6pGRbPJmAri0OokceSual2hmc0VriNmY=",
@@ -2033,6 +2058,18 @@
    "module": "sha256-lYBVD63Yll7/0JcuBPyr18a4tGnbZYJETGBDlhpwU3w=",
    "pom": "sha256-5qaM9mg8s0uAuqRMq+AKR8yzYVAK1ANjoksSYKFVePg="
   },
+  "io/github/osipxd#encrypted-datastore-bom/1.1.1-beta03": {
+   "module": "sha256-GBor/eTN+9+f93hUMI+MTRb8AdlXlmZGt9C3uIUV27A=",
+   "pom": "sha256-reYGV+QHTK0UFv+kvexfP0O3zL8m7G7lcbADwKlrq5Q="
+  },
+  "io/github/osipxd#security-crypto-datastore-preferences/1.1.1-beta03": {
+   "module": "sha256-InDj/4+WIc5PJb80+oinAZ8WbTAK3jUjag2IZnVAPfU=",
+   "pom": "sha256-Sxx7OzBfF5oNyiavwvFAlQfhpR6jUQKlfgmBFJ+yOYU="
+  },
+  "io/github/osipxd#security-crypto-datastore/1.1.1-beta03": {
+   "module": "sha256-jD8ePehOFcwUKb4ZlnBqMrMRs5GeINdZgxFQSQkyaPk=",
+   "pom": "sha256-WMAz1/rb9gj20GhvBqOFmNTTR5uFnLUyBbMLK3bcAfA="
+  },
   "io/github/pdvrieze/xmlutil#core/0.90.2": {
    "module": "sha256-h13of98HvSr9BM7PRgnTA8adxpnAJD2UPXuLR3WC5ec=",
    "pom": "sha256-cZNkfkOFEPBfYeVd6cDcF9hHe4R3ndIyadDs6EIk1IA="
@@ -2091,102 +2128,103 @@
    "module": "sha256-iudmnpXhbVcoZ74lGx6jkWg3X//6ksd/ETjRSk80GgY=",
    "pom": "sha256-SzlUFp02r11bGgxSfgytL026K1PGyFdvRsZkTG6GZoo="
   },
-  "io/ktor#ktor-client-content-negotiation-jvm/3.0.3": {
-   "jar": "sha256-aDgpNjNFq7WeIPat+zMj1quxALpNRsEAAvoMG60UlTI=",
-   "module": "sha256-rDy3We668Sbg7GQ0roWdraA75HRrMZyA9c+SuO99Q+g=",
-   "pom": "sha256-zklXo7R70h+ZMV8gObY+EvH6prLg0OqxaBT0QndLjX0="
+  "io/ktor#ktor-client-content-negotiation-jvm/3.1.0": {
+   "jar": "sha256-VSb+C0fISQmx5gSbtcJ3tnSip5dwN5y+5j3OGnvBsm8=",
+   "module": "sha256-kMR+ns8mqIFRONXzNdi15CYqzo2QTL8uV77aQDCPv+0=",
+   "pom": "sha256-7U6Qj1kRIQe8koJo7OK4ICb4TMtZwzI92z6hsR87WFQ="
   },
-  "io/ktor#ktor-client-content-negotiation/3.0.3": {
-   "jar": "sha256-tf0o5iw51qB4Y/amkLk1yQc/BPBXOCMacir50TBQnQY=",
-   "module": "sha256-O06FUfzviypHULgra58ADv9XY/akktPteVqFjSn7Zxg=",
-   "pom": "sha256-L3mineB78DJCmODDH5HCfdFHKbpuPJI4vxbw+dGnyNU="
+  "io/ktor#ktor-client-content-negotiation/3.1.0": {
+   "jar": "sha256-fiokvhpkCN4pgoV1Rzi0yEMGY9MB/S2U8tUO4a1OyCQ=",
+   "module": "sha256-KiDCm1IW4owhZ/t1Siq1Bh74l3zEasusnyjhd6zm298=",
+   "pom": "sha256-HJuBXBrKFDknSTv4SGMFLircKcgUwcGGrjBDg4GZEtY="
   },
-  "io/ktor#ktor-client-core-jvm/3.0.3": {
-   "jar": "sha256-49F00WVIAjgFBBsppC+xNb/jGCU007+fg51YITN/jWk=",
-   "module": "sha256-3sxfruNVHBOTGs+UZAEoQG3aCOdeS9kQpVJPy7zmRcY=",
-   "pom": "sha256-VgcmMBkZXnsr3L5IXN+6Q0TQ2re+BuiDU0Q6kMtVuQE="
+  "io/ktor#ktor-client-core-jvm/3.1.0": {
+   "jar": "sha256-9Ejei8R+/7TmyolFYZLB8hw+dewwNJoXA9ozijykTzM=",
+   "module": "sha256-/4H86vkqPW8c9imVp+XYG8iMeoO6X1a1u/s3+++W+vk=",
+   "pom": "sha256-iJlch9K14MOSFOumQJxuRj4vcIchfd+twcpVwcPM21g="
   },
-  "io/ktor#ktor-client-core/3.0.3": {
-   "jar": "sha256-1eWGy1qSYIx8Eu5h9Q2QNYtZtSTWuiXOE9LuJqX87/g=",
-   "module": "sha256-xct1TTMOkdHNf3fMCCBeeT57xmmpyuGHqiEPs+dc2as=",
-   "pom": "sha256-6f576kgFKdQhOWzkAMDGhPHLZDpd2O9w40xrOSPU0WA="
+  "io/ktor#ktor-client-core/3.1.0": {
+   "jar": "sha256-sfIlSQ+Pw1vwnT/i9xZQToP2OjitnsJb4NT+DJi6yCw=",
+   "module": "sha256-TXYnlnNUHAw0NQHrIiTQxUEu6RP2hbdZ0kDX4h6v/b4=",
+   "pom": "sha256-Ea4eu0C83tctLhqoXAAApTUKaxTkAy+1A388eVOhtqc="
   },
   "io/ktor#ktor-client-darwin/3.0.0": {
    "module": "sha256-GXxqh0vyPTsH5HPIUnpG34WtfbRwQ6XC4uBga1rsJ3c=",
    "pom": "sha256-5vYXKJXZezPLdShe5XWT7Jf3CMEptt0XSlEl0MAg6bM="
   },
-  "io/ktor#ktor-client-logging-jvm/3.0.3": {
-   "jar": "sha256-R2H16prp1IOdNgmKh0dhmqpIY1wcpmFqrcYvGGWzXZc=",
-   "module": "sha256-g7e0XlhSSinSqUpJ7NFRTygTGKUP3ORKPNGD6cXIIYM=",
-   "pom": "sha256-KtX0HMIZOeZRkbih4ToA4CqWBIfPgz9XM8Sc7m95rEY="
-  },
-  "io/ktor#ktor-client-logging/3.0.3": {
-   "jar": "sha256-Qjby6gdng1xm1Wsr1w/gQYRr7U3LYv7xokT5O5Fr3tI=",
-   "module": "sha256-n5sz7/EyVnKVMCgT0YFbIn8sexc13FiKKL6W5AiccbM=",
-   "pom": "sha256-Mp8+BZnDBfeXSghqg5EzH0X228ybCmrB6Pph02Sz82I="
-  },
-  "io/ktor#ktor-client-okhttp-jvm/3.0.3": {
-   "jar": "sha256-xJeTGhzEGS5Z0+KMObq0qCGgLaCFa3GiAUqBS7ZFh7s=",
-   "module": "sha256-DpTIa+mzA6BtPOfXSVpJaWMKLozomdrxgPsYj5Hs1rU=",
-   "pom": "sha256-xek3sLqW02ihQvJkQF3TnJSzM/PWUv9J4aZLXbmcUoY="
-  },
-  "io/ktor#ktor-client-okhttp/3.0.3": {
-   "module": "sha256-9fHFhEI9HnODrdpaynk63vSVMEBUty3UZAHzsi3DrVY=",
-   "pom": "sha256-Rc6DKu+ErLWCjooyjQgE5SKK2t0VR8znui2YZA0m9FM="
-  },
-  "io/ktor#ktor-client-websockets-jvm/3.0.3": {
-   "jar": "sha256-NMXDA+w92+udxFJYITbFWBlZf8S4D4lVnWUQyQsoaE0=",
-   "module": "sha256-DAjZJFD62+kIzB6z/SSdBt2KTN/Hz9M8uQq3HBsXAqg=",
-   "pom": "sha256-NhOfIiFS62v2jMumGl3xtrbbP+qOPjFGf5FWT3X8Zyk="
-  },
-  "io/ktor#ktor-client-websockets/3.0.3": {
-   "jar": "sha256-IgWqCSKnh/+7yQFLN31HxMzQNELKWOATB1tclloQNBQ=",
-   "module": "sha256-cWZ3z+Zt5OnlZnbhHi0RrVwzCZjeOSwTSZhN4q0Le48=",
-   "pom": "sha256-ce/3eXnBMNnpsu9yjK9DqucmpWfriNDmZtyluI1gTM4="
-  },
-  "io/ktor#ktor-events-jvm/3.0.3": {
-   "jar": "sha256-MX7nretD4Zdxelq2H6PYdhUUgFygvP9J3gKcTW8rPfI=",
-   "module": "sha256-RVzDSuuuDdSNjWBrDTj2WZFWpnkJTgGMG67D9B8Kzqw=",
-   "pom": "sha256-Y2KIIkC853sxXrLl2SXFvw4zN1ewUW1ninG5mtkZnpo="
-  },
-  "io/ktor#ktor-events/3.0.3": {
-   "jar": "sha256-CQvgXMGJhYpxpf+T7CnpRXabfnlh7aWFd8Ez5izR5Y0=",
-   "module": "sha256-VNDDpnBZJuZf8ff4JLy/ef1V3v4wiHIIIkvuEsDCEgI=",
-   "pom": "sha256-Si3R81AzjnXj0aubHjrXSqcwOiXFuQIVyi4VPIzXvP4="
-  },
-  "io/ktor#ktor-http-cio-jvm/3.0.0": {
-   "jar": "sha256-uMqpcgttvrmKEuPXZlLZePe9237p0QO4xHJ+SK2t+Ew=",
-   "module": "sha256-F1/xTt58LIlDrv6ZM1mfNI0twO4Z0bMJnR0P2hm6SOg=",
-   "pom": "sha256-hcmW2+P201EgrxIjDwMrQ7d4x0H4tfHZJWgCvsFj9CE="
-  },
-  "io/ktor#ktor-http-cio/3.0.0": {
-   "module": "sha256-BryhzL2ZnhkXL9sMP9fFchEO2Zb2er/p77yKCqOjX4k=",
-   "pom": "sha256-rQVo9KYQTK3KH7vr8bytRxo5cPCCMfE5Lv3WhMZeMKI="
-  },
-  "io/ktor#ktor-http-jvm/3.0.3": {
-   "jar": "sha256-Dk44tfcJjyafOZYs1480eQJ2N/OXAXZ5ikG+gr1G0so=",
-   "module": "sha256-iy4aRxXd638a38oLsnpm5LV/C6X9vbxv9j5A15go+VQ=",
-   "pom": "sha256-09Fdt7hPKCZG/KCs9jyaw7GBG8FnICgA8uTGuDTh8a0="
-  },
-  "io/ktor#ktor-http/3.0.3": {
-   "jar": "sha256-S1Z8m9Q2IBrzuj5YolrDfmWunrzcEbjM0PXHRPJynUs=",
-   "module": "sha256-YVYfRIs/lrxSze7ctVXlZoXH6PM/vq25UXlMViX2p6U=",
-   "pom": "sha256-xNW5v7pXAsJ61x4/noI9Em6ltL/8m6/7ldFuzXELwuw="
-  },
-  "io/ktor#ktor-io-jvm/3.0.3": {
-   "jar": "sha256-WH9qpKItr0hOu4TuVRPxuJjg/u6scUvS/g3SIy9XreU=",
-   "module": "sha256-q13x+WpG8rNi1N/sYLfWSXJn1eAPIRDEfymJWQQuGTE=",
-   "pom": "sha256-LdELpc2HJyPtDLRNtSlYzAEOUoATTPv7CezOLfYm+lw="
-  },
-  "io/ktor#ktor-io/3.0.3": {
-   "jar": "sha256-MMrdHTfIdwcEq8dQ5upou6Q+Q+4F8GhyuszXqnSgTGA=",
-   "module": "sha256-w1bCUQ6Bkv7sGDlnoxWziAYt8ILiJ7Zr2aow0GKOuBs=",
-   "pom": "sha256-LiSeGI8KVudkhIJPpyDeKM44yevN6UXB6k0MNdu1RGo="
-  },
-  "io/ktor#ktor-network-jvm/3.0.0": {
-   "jar": "sha256-aKbOFcq9o5XK+Nq1X6+NfcnjH3BshrLOkMz+dHSIwwU=",
-   "module": "sha256-QQObTaUHAcPcLz0ef8qOhRrQPvN7Rndws1JQPo2MoRY=",
-   "pom": "sha256-84dDKHVkySEeG9z4f5anqHzR/TiiZqQsBjkUPDbESPw="
+  "io/ktor#ktor-client-logging-jvm/3.1.0": {
+   "jar": "sha256-MUYEPqwv7bA1nkSnrQDyfOUJizLamfxBGwOmrO01ktE=",
+   "module": "sha256-QrrjcmwF7iontiLSTGFRpzP+pvw+3A3IIizNmDCoNrA=",
+   "pom": "sha256-VvNwrs0R1Cvps7Us0U1/1t5lojz/l/HXWQ/5wxyHhsk="
+  },
+  "io/ktor#ktor-client-logging/3.1.0": {
+   "jar": "sha256-UN2kNIymlruuzKdXVW4y3Qx3tq3jAwqZ9JG4n1+rFFY=",
+   "module": "sha256-wBsI4Tl1awtDrbafzhW6fBPLe2oAotYJ1OfJXRw6TVs=",
+   "pom": "sha256-6DU/9BdXZnqTqUK4fqvcWAlrLMdHiiH6PlPKFpRxVKA="
+  },
+  "io/ktor#ktor-client-okhttp-jvm/3.1.0": {
+   "jar": "sha256-WCyY2WriuT0lu9/bi6E41crnHayPZ7U2K+Tk43agYAA=",
+   "module": "sha256-xhDWz/m1/kRnzNXjpbvjpYijn7mgKldswCCqG/5rGwY=",
+   "pom": "sha256-IU+6Ig0xLRoPsMpyUe7b/4Ibvta2/y9RrN5x2yz2sFk="
+  },
+  "io/ktor#ktor-client-okhttp/3.1.0": {
+   "module": "sha256-5de9cPQo9oWafDyk72XuiYkJh0unA349wdRGooF1Vo0=",
+   "pom": "sha256-EtL0zFp9ga8SsJNz5+biHjEi0dHEsuYUKMeCb7P2lOs="
+  },
+  "io/ktor#ktor-client-websockets-jvm/3.1.0": {
+   "jar": "sha256-/u1bX/FpqmsrKXpVIUphOHMjlwhsmBfYVAhDYuBpgCI=",
+   "module": "sha256-aCTAdJBpomPa8roa1yqcCWPHvJ65kM27yxCCiGkrQwQ=",
+   "pom": "sha256-pEspQHTT06GRjE6vHGLQXTmaVNKEr6Wdei7xhWhlmQA="
+  },
+  "io/ktor#ktor-client-websockets/3.1.0": {
+   "jar": "sha256-6bdffANM7GkIuBQ/Kspj4WApYY2aO2vAYtep3VIc/Ss=",
+   "module": "sha256-hVU5Uj7H+TZonim81qVRWkRoMnLmxmn+rGwvVwY4Bgo=",
+   "pom": "sha256-zLrVizvEK9P7T3h52nBlArXWrYtvx2W7LlCscwlQ/Q8="
+  },
+  "io/ktor#ktor-events-jvm/3.1.0": {
+   "jar": "sha256-9Qvubvaud9Zq8cqikxgOry5HB2Jbo3bqAbG63GhrPoo=",
+   "module": "sha256-dwSrwVtchzCms5gLBYb6IXMfV5npzWCtzOVx0fQ+kf8=",
+   "pom": "sha256-ZFBlrde4FUXeXWBjsD5aRta0DndaqwGn132u8bO2EsY="
+  },
+  "io/ktor#ktor-events/3.1.0": {
+   "jar": "sha256-bSRgzyLWbD7cYaoAAaPMzXhV6wc9hng0d6RqWDkfpY0=",
+   "module": "sha256-77Jj7IeSVLmJ9SFVEb0PPfRP2TEfjPgW390AjgHmrXI=",
+   "pom": "sha256-0TbbbuDfSqJYdEkJxfF1EpOqb9EAVN731xib+OYcrUQ="
+  },
+  "io/ktor#ktor-http-cio-jvm/3.1.0": {
+   "jar": "sha256-U21gFSIw0tsje3mQjP0g2cb+B2sWxua1rB4vchlvKy8=",
+   "module": "sha256-qMBqDOc0JlZBdcm2GSEQ8t8u/dRKjnDLOiyJiI98CN0=",
+   "pom": "sha256-EOCpHTgbanvM/Q3O9MouQLqdU0F2tdzXbivVLet0zFQ="
+  },
+  "io/ktor#ktor-http-cio/3.1.0": {
+   "jar": "sha256-0w16y8JrNH+elyNC1AvJIOqO6c4lx3fEwwi8Xg3Xa1c=",
+   "module": "sha256-ZC7T1+yHHwySuZ57bzTDeR2ydlLynL2V+YUmmxU0J6M=",
+   "pom": "sha256-HfisWfEco7p5vIyGxSHKxDjJ/2F+U2iju6JCBhkEd+E="
+  },
+  "io/ktor#ktor-http-jvm/3.1.0": {
+   "jar": "sha256-P0EdpykAU0yn+98U2ClGID/5zuX51Asdoa8LT1cxvAQ=",
+   "module": "sha256-oU2k9zOnbcdqFBFvO8AVuMmPfL++HYlREzmkwxgZLto=",
+   "pom": "sha256-Fe5Hvs3813fZg/86cCcIdwB4fIG3zSv4af3IlvwQS4M="
+  },
+  "io/ktor#ktor-http/3.1.0": {
+   "jar": "sha256-Cq9ELHFqJdZepZGTKYA8oilfnQ0GnKZaxbBl8QqCI6M=",
+   "module": "sha256-DxL4nKNTV9lrnDm4cZUNnyE9ionS5WTuDpWv0m5+GFA=",
+   "pom": "sha256-LvtRa0ILk1E3nABUgAQ9MPiBqMez9Cu6IFPtIVOL/xw="
+  },
+  "io/ktor#ktor-io-jvm/3.1.0": {
+   "jar": "sha256-il7/QB0MOnIMJxxigfO+fQXvln8/5FlVtWmL+wDS6Mg=",
+   "module": "sha256-gSNUqxpnUj4SBIH7TgWrzs44uKmf9jlsbm7BrWEUjh8=",
+   "pom": "sha256-T6wi6sVBy1+RGshwGYSYn6qgoPojWBBzvcXv5p7pVKg="
+  },
+  "io/ktor#ktor-io/3.1.0": {
+   "jar": "sha256-Tlqa/YsK7F5aAkkbOu5yrBmSW1FJu3eb4mqvGw0EhOA=",
+   "module": "sha256-8Xz++TUJcpoiIwv26n3rstVMkkpzHbGZMuISrtIZ+mQ=",
+   "pom": "sha256-B8tQUrWU625rE3rwzr7Rhwm0ddn6v8Dd8K2ebVp/mkU="
+  },
+  "io/ktor#ktor-network-jvm/3.1.0": {
+   "jar": "sha256-NaffB63nqBPYqacDoHexlIXQVqkGKkKD0Owupu5KQAc=",
+   "module": "sha256-RAdfrIxqmpYyk2k8oVSoEYw+Q1fq0J65Th7XZ+1CgE4=",
+   "pom": "sha256-j2N+rwDvRQNAoDQQCUIx8RdPXDoz/K2aYC0MkcMM30s="
   },
   "io/ktor#ktor-network-tls-jvm/3.0.0": {
    "jar": "sha256-w6Xr0Z1DiWKpZFjTptuyJDJTxSjWtgloLPObh68bkNk=",
@@ -2197,69 +2235,69 @@
    "module": "sha256-zSpBln//ZOOe8ow60Hta9o2BF0C+eIJVCj24o8qgoAM=",
    "pom": "sha256-WsIkLG+Uxz8ZmNky70+OxI8omNwjuunuPp5F1xdYChQ="
   },
-  "io/ktor#ktor-network/3.0.0": {
-   "module": "sha256-3EgpWzP2klWeajqD3fBLMXBIVt7y86oaF4x7qyKM4qQ=",
-   "pom": "sha256-A8TtZp2CmBY+KwEWDTKyqtNMpMtY40U8UYP6xzjY2NE="
-  },
-  "io/ktor#ktor-serialization-jvm/3.0.3": {
-   "jar": "sha256-eOsgTktY+TV81/XHqS0wFRhIjHIb7+22w4MtxMMqA1Q=",
-   "module": "sha256-/QBBxiRStmOzKZA4TZBkWEXHu72N8d/NUtQzDDyNBII=",
-   "pom": "sha256-L3hCaHUSjqN/PO03owpHhwxgQ065Ifvco5DxoXHRNAs="
-  },
-  "io/ktor#ktor-serialization-kotlinx-jvm/3.0.3": {
-   "jar": "sha256-EB+pOpuwobcNQQg0u60+egYKXrjaC6dvPG8Ac3reKOo=",
-   "module": "sha256-brj7UBN/2ybWXxEHLnnMNY+Mhghh7cZ7ehUmJaJHdCI=",
-   "pom": "sha256-re+2TEshFGtgUXi39wsiFsKlevaAHfYLw1btwVldgm4="
-  },
-  "io/ktor#ktor-serialization-kotlinx/3.0.3": {
-   "jar": "sha256-d+tmgYc8Fv/Gd5OVY3Qw+jldzIphexA3aRXYzgD6QmI=",
-   "module": "sha256-7ceDs6ZgpkliVP5DkM2cyYzYZ/rin3zj7qME6+ggWYk=",
-   "pom": "sha256-+LhknmxsFP1A3FRXQ5RFVYqkLGPXXf9qDR9wg8M/S/A="
-  },
-  "io/ktor#ktor-serialization/3.0.3": {
-   "jar": "sha256-hbl5HFFOpCYvCJ7tuUpE5gsftThNXTmGe1graLzsOyY=",
-   "module": "sha256-zNWcxlrfzXolXF7GnTht+PlrCMN/EYA2rgRS5sxHYJE=",
-   "pom": "sha256-aXBtaEGsAqiUDblGREJSlxFRhEn/QI5fswPnA7jmMEQ="
-  },
-  "io/ktor#ktor-sse-jvm/3.0.3": {
-   "jar": "sha256-X7/Cgzc4vCg9W7hGS/9I4I57UmAU4O/1go76nmm//fM=",
-   "module": "sha256-+mOIQpHIYZJF2avYNOF90DoXhfgVcJWEv5tpp4HWfJg=",
-   "pom": "sha256-Myqry2VHgNg+av6BCr133TFLIiD/JD/oqSnpM13g5Nw="
-  },
-  "io/ktor#ktor-sse/3.0.3": {
-   "jar": "sha256-7UrTKpWceOcN/fiDCXe489m8Cuub94+umWWLmFk9YqM=",
-   "module": "sha256-PMJac3BDqqM8hGZOEvxnLuOtMqR7yEXb3ah+HK35Zuk=",
-   "pom": "sha256-Fi+u9BKf0iyy2xutw98lLUWPhQd/3+c8KfQNf/nKDfU="
-  },
-  "io/ktor#ktor-utils-jvm/3.0.3": {
-   "jar": "sha256-SUjsATtxQX//yuGH5Kp5Q/JOr5ByEKSsm/hTrycTG3I=",
-   "module": "sha256-pUPSg/HrmPaqG6UGdA70M4bSrhUglhRZDHcZ5EJRhLw=",
-   "pom": "sha256-+EoAVAjeC5x63M0Swmo37DD0S8ifmHw0vQAhDJahAuI="
-  },
-  "io/ktor#ktor-utils/3.0.3": {
-   "jar": "sha256-s/8OYxM9DE/GuIQplcuV+ylq+ruYCkLx/GqK5dDm2SI=",
-   "module": "sha256-OreK94PHMrIAxKy/ZpsAYPLPmASAedqRJ9ycdZEv7PQ=",
-   "pom": "sha256-lxYtdXQRaUWqtTuW0D4IIuXod/xrIqHfSeDqmTcB7Hc="
-  },
-  "io/ktor#ktor-websocket-serialization-jvm/3.0.3": {
-   "jar": "sha256-gM3P1ziUjhI3ROJFNKdS6Qs1OzSFpcSMivF6JGepbnY=",
-   "module": "sha256-JgMKXx6mhHZwPTb8FLNytaijylYJiJ7Wcp/oNtFhNew=",
-   "pom": "sha256-zw633JtkOewYf0fToZM2j7hXItxp7J8THa7uprqcyG0="
-  },
-  "io/ktor#ktor-websocket-serialization/3.0.3": {
-   "jar": "sha256-Tyc3rI8MQRsTZU0Gv6snnKNj+U8xfzXDSRE66cgmHmM=",
-   "module": "sha256-f3JJr4JRNr/obL3xhgLxOPo48O2dMzgyRrvgfBi9KBQ=",
-   "pom": "sha256-YO0NZykauR5ZJ7e9mD9JZ2KzGlmVdWdRjYoHyI2syic="
-  },
-  "io/ktor#ktor-websockets-jvm/3.0.3": {
-   "jar": "sha256-TssI0z3A18nWuUOys+cG89Vfq+9YSwxy+y8MW6ig63o=",
-   "module": "sha256-GA/D4l3iTChPv0G6Dzs97Vbo83mV9M50pdIviZw/yYg=",
-   "pom": "sha256-QnP9T07krB1l8+i8irj2fgiMkr6P7sf5TVGXMzyDyhk="
-  },
-  "io/ktor#ktor-websockets/3.0.3": {
-   "jar": "sha256-D1GFDwNsX2noVgIl29G+fmsEI1RdUhUH65K5SsB9Nak=",
-   "module": "sha256-hqDKckpORnFUK5NH3PfR1V1bkt/ou6rG1aCvgCiVLac=",
-   "pom": "sha256-M70CqHGUfJU4yn6CZe6vbWm2Tnj37M5UXwGEtssE6Rg="
+  "io/ktor#ktor-network/3.1.0": {
+   "module": "sha256-gsDJkXe2+YxWXSF8i4bonB/T42CkKEY2B7IjiHdVwig=",
+   "pom": "sha256-V5eLmjmB749yVREEyO0a399PWXMHgGBU0y1666tPleQ="
+  },
+  "io/ktor#ktor-serialization-jvm/3.1.0": {
+   "jar": "sha256-NDLU8a+TRRQW5n99GIeoNje9qcPjnTHHywI2UzTG7hA=",
+   "module": "sha256-CI6+D4Mq+/jv6TT2pmRGroLRnfb0VUtqK+YsR/VwFHM=",
+   "pom": "sha256-y+orTEUZ4XwQtkpapB1HLQJPkkgc7szH+FLoHgSOM4M="
+  },
+  "io/ktor#ktor-serialization-kotlinx-jvm/3.1.0": {
+   "jar": "sha256-6X+C+3TaM45Hji4O013rOWkkL1g7huCObtTMr4bZDMc=",
+   "module": "sha256-fFyoIYI9Gozk696di04VxHb7TQ+r7hUsp2Nrk3PQPM8=",
+   "pom": "sha256-pA3qgfyR1usjRtDj2ovBWqYWiZExObM+H7Q7PZbmd0w="
+  },
+  "io/ktor#ktor-serialization-kotlinx/3.1.0": {
+   "jar": "sha256-2oyEt8tTnXIG/6oFab9erGGiwZScvnB9MJ3s58xZNME=",
+   "module": "sha256-wfEmLHQ+zdEZSVMtE0kKEwj702FaJplWbdIAXCAvKcA=",
+   "pom": "sha256-Wb0lN+w0H6ABitQHEWzaGfBlM23vFiU0YDWTkLvQOoY="
+  },
+  "io/ktor#ktor-serialization/3.1.0": {
+   "jar": "sha256-/mRerfpBDnOiNtQt1IDEe++XxPyVN896xb5TfIVKYNc=",
+   "module": "sha256-UqkiRx6Ckz1gqw+cOWEJOufZyGn8peVE7LwOodjsgTk=",
+   "pom": "sha256-vy7tiefujMD1QksZyIt61Dw1gapwyOe0QT/Ku81dTY0="
+  },
+  "io/ktor#ktor-sse-jvm/3.1.0": {
+   "jar": "sha256-vmKPzfnrcZSeAIEvHKJZ2SoXOFQPWEKskUsyyNnxP3E=",
+   "module": "sha256-+NijcNxryur9/vTzhMYR6DYSqbzgaQovh8Tlw+o3QsM=",
+   "pom": "sha256-vPA+SAD7NBDF18BwT7y1DpbjSSfaxQePnKs/WJYKgVs="
+  },
+  "io/ktor#ktor-sse/3.1.0": {
+   "jar": "sha256-nyZF6uMb2DBQYGAzR6be4HVKivytmn2mQoVq4B7VKrA=",
+   "module": "sha256-9FNsWXTjLSSZZR2Mg8Z8dfInuVMLWKgotujEImBvp3A=",
+   "pom": "sha256-xDqWseHWISVzRX1nE7SuJne8qsi1+Wg9N9oV0Dvr/vc="
+  },
+  "io/ktor#ktor-utils-jvm/3.1.0": {
+   "jar": "sha256-vCaVMIeaHbaWH0zz8/epX/x7LNo+0N6Y4VsT/k3e8NM=",
+   "module": "sha256-kRfk2qsKCiGOypjhUZC/FNwE2LyUyKWQAjUqQM0AUjU=",
+   "pom": "sha256-1lqKIrErRQ+KNaKb9SFOx3qM32Of/bxBzCrhycO2LNU="
+  },
+  "io/ktor#ktor-utils/3.1.0": {
+   "jar": "sha256-D/r19TJIfFKtT0URCyYttab5J7f4GdyjRL70W6YGiVM=",
+   "module": "sha256-kMyn71I3msfXwhUYACu6ccpjH2V8UpjXFeDOc71psmg=",
+   "pom": "sha256-vA3hI+y41AKXAjXCGM6PDaaEEkTjTZSq7YV2QOrGVa0="
+  },
+  "io/ktor#ktor-websocket-serialization-jvm/3.1.0": {
+   "jar": "sha256-cmDuBJAdOKLIgXEp8zNUESUQa7bFOOSI03Zh+eYootc=",
+   "module": "sha256-fvVAXOvtB5wHtCX0XnmKycM1jsEcqsnWkeplzBJ2HG8=",
+   "pom": "sha256-2vu1i3OABEHo4hUkZm9p/UnfHbHF0qXmaw2Bw9ewkgk="
+  },
+  "io/ktor#ktor-websocket-serialization/3.1.0": {
+   "jar": "sha256-ppr+goAKomVEiocPZbom2UxsdWTIY7aa9Owuf4XRcU4=",
+   "module": "sha256-d8pHWGhriIwLIaIAoctC1l+dKN86KEsuh19/AfQ+Rtw=",
+   "pom": "sha256-o2lhLku5i7Sdqc3sFqZasx5vXW2ebm0rWvGIfPVM3T8="
+  },
+  "io/ktor#ktor-websockets-jvm/3.1.0": {
+   "jar": "sha256-LOaH+nkfbr4s8OYiaWbFjuV+bLn32DcUXo6zr3jjNBg=",
+   "module": "sha256-HbcG2oTLjqHXEU2qrl08QHBZJtPFxfjnQpOuqZqHz1U=",
+   "pom": "sha256-PBBKITpqL2DkSKgEW4pwa1jFATWjj1DyfP5D0NTgzG4="
+  },
+  "io/ktor#ktor-websockets/3.1.0": {
+   "jar": "sha256-Crlm6gjSDft9unCdJksxt4TU3T4XNFZjjprMc8Mn9KE=",
+   "module": "sha256-Jqb+olhdQfgMqzDsBpj14xrvZ/IzhFOSd0Ds6hTOqc0=",
+   "pom": "sha256-AQsfSEfcjDVKRfvQ/O8WqTmPsi7lioswM8JDdmBfaEE="
   },
   "io/netty#netty-buffer/4.1.93.Final": {
    "jar": "sha256-AHx9nDeN8C05BWfQ1931Qv/dsCG3MT2/UCOSET/6uwg=",
@@ -2427,6 +2465,9 @@
    "jar": "sha256-ns6ovysbOZY5OdGLcEZO72DFCP7Ygg+dyroMNVGOq/c=",
    "pom": "sha256-G+s1y0GE5skGp+Murr2FLdPaCiY5YumRNKuUWDI5Tig="
   },
+  "net/java/dev/jna#jna/5.13.0": {
+   "pom": "sha256-9RXCV4F49FJH7Mp6nh2xCVMbHELyQk4lPO6w9rjUI3Q="
+  },
   "net/java/dev/jna#jna/5.16.0": {
    "jar": "sha256-P1IzWJp5nrZtwpaa+jQz+1aFnT14fFi5vH3Z6G8KJQw=",
    "pom": "sha256-9h/SxEqlg/Kiy8X8Z7DxmpIDyofV8OGNPVAwy+OQgIM="
@@ -2518,8 +2559,8 @@
   "org/apache/commons#commons-parent/73": {
    "pom": "sha256-TtRFYLB/hEhHnf0eg6Qiuk6D5gs25RsocaxQKm1cG+o="
   },
-  "org/apache/commons#commons-parent/78": {
-   "pom": "sha256-Ai0gLmVe3QTyoQ7L5FPZKXeSTTg4Ckyow1nxgXqAMg4="
+  "org/apache/commons#commons-parent/79": {
+   "pom": "sha256-Yo3zAUis08SRz8trc8euS1mJ5VJqsTovQo3qXUrRDXo="
   },
   "org/apache/httpcomponents#httpclient/4.5.14": {
    "jar": "sha256-yLx+HFGm1M5y9A0uu6vxxLaL/nbnMhBLBDgbSTR46dY=",
@@ -2985,12 +3026,12 @@
    "jar": "sha256-xf1yW/+rUYRr88d9sTg8YKquv+G3/i8A0j/ht98KQ50=",
    "pom": "sha256-h3IcuqZaPJfYsbqdIHhA8WTJ/jh1n8nqEP/iZWX40+k="
   },
-  "org/jetbrains/kotlin#compose-compiler-gradle-plugin/2.1.0": {
-   "module": "sha256-hdX/KkCm7FHIhrJPRAUiydowu7jAymY7FD6i2Z0v/aU=",
-   "pom": "sha256-+wtT50BbzpD37CdJdZ72gP69q36SkDJ6IZ7W5nCLuh4="
+  "org/jetbrains/kotlin#compose-compiler-gradle-plugin/2.1.10": {
+   "module": "sha256-EJRNxHIdvSYWmhmlJ0udD/3Sj14hmefh5UMYW26Yigs=",
+   "pom": "sha256-Ie6/VD2madsZsDqGjhWbqJpouREV31NZXuNRk3g3S8Q="
   },
-  "org/jetbrains/kotlin#compose-compiler-gradle-plugin/2.1.0/gradle85": {
-   "jar": "sha256-zIwJYqry8Yb5Mw3sMrJgfzHBN/IwccyXtfSMM1uRlck="
+  "org/jetbrains/kotlin#compose-compiler-gradle-plugin/2.1.10/gradle85": {
+   "jar": "sha256-778emboKZUK2OxEWKrQYYx750rF+eX0Yz6KH1yl+Fjo="
   },
   "org/jetbrains/kotlin#kotlin-assignment-compiler-plugin-embeddable/2.0.21": {
    "jar": "sha256-VNSBSyF3IXiP2GU5gSMImi/P91FQ17NdjnMKI34my9E=",
@@ -3003,110 +3044,110 @@
    "jar": "sha256-cLmHScMJc9O3YhCL37mROSB4swhzCKzTwa0zqg9GIV0=",
    "pom": "sha256-qNP7huk2cgYkCh2+6LMBCteRP+oY+9Rtv2EB+Yvj4V0="
   },
-  "org/jetbrains/kotlin#kotlin-build-common/2.1.0": {
-   "jar": "sha256-Ol006LHti4DuItVEiMKkJc97aFSBkW1yb/uZlAiNLLk=",
-   "pom": "sha256-DjXCRE1GAU363gdgFreHydUz+YWBCd8eTOZ87U0alsM="
+  "org/jetbrains/kotlin#kotlin-build-common/2.1.10": {
+   "jar": "sha256-mXapS/X6gXTrOY+3Y0u59GUuBVfJhzfLJi7qUKPg4l8=",
+   "pom": "sha256-zo5bvGb+sXKAsxWzo1WjgeB84qxe1/PVYBeye9RkAwM="
   },
-  "org/jetbrains/kotlin#kotlin-build-statistics/2.1.0": {
-   "jar": "sha256-MrwDdkU13bwtsfmINlea9rYxyL6mIHGGSrAhRfJ2n7s=",
-   "pom": "sha256-LIxqxM9TTqyrqf9e0/pF2AKdOjGyEengAt/Oefx6Ico="
+  "org/jetbrains/kotlin#kotlin-build-statistics/2.1.10": {
+   "jar": "sha256-8XMePfcMSH0QB0tGAGQpLY99xwQj1IVkGN2Sb6DaXYM=",
+   "pom": "sha256-qU9wshjcayKAYaLTq+ERNpMejI9onWsCh8T85Xfb9CM="
   },
   "org/jetbrains/kotlin#kotlin-build-tools-api/2.0.21": {
    "jar": "sha256-j8orSvbEzyRWXZp/ZMMXhIlRjQSeEGmB22cY7yLK4Y4=",
    "pom": "sha256-zL2XaTA2Y0gWKVGY5JRFNPr7c9d4+M1NQ588h7CQ9JQ="
   },
-  "org/jetbrains/kotlin#kotlin-build-tools-api/2.1.0": {
-   "jar": "sha256-8UW4FPnAEyjCw2mmuPx3Q0ysAqfWjw4F0N1MraeLusc=",
-   "pom": "sha256-48/I2o3fO70/DKBxg6Uf60iT6Ly4/ugB9LjOBe+UQ6k="
+  "org/jetbrains/kotlin#kotlin-build-tools-api/2.1.10": {
+   "jar": "sha256-JXFnlQAsewLbzOUQyZFvrn6UaFxIePT3vzxNA+yRqr4=",
+   "pom": "sha256-nGYMBDRvBWBfxozxgDeda3yDTnO3moOZoNy3Rthah00="
   },
   "org/jetbrains/kotlin#kotlin-build-tools-impl/2.0.21": {
    "jar": "sha256-um6iTa7URxf1AwcqkcWbDafpyvAAK9DsG+dzKUwSfcs=",
    "pom": "sha256-epPI22tqqFtPyvD0jKcBa5qEzSOWoGUreumt52eaTkE="
   },
-  "org/jetbrains/kotlin#kotlin-build-tools-impl/2.1.0": {
-   "jar": "sha256-lYgnvDcR/Dw0kfx382epma1Vg1KxorMtGPWRbM4V7Tk=",
-   "pom": "sha256-WO6VNCDFPh6jq4lqrvmWSWC0RMqOCgf3bpUeBcYhAvk="
+  "org/jetbrains/kotlin#kotlin-build-tools-impl/2.1.10": {
+   "jar": "sha256-ZWZ1x/B9nL28lPCY80lTVx7j7Px7w+JXqAfzgHn6SGk=",
+   "pom": "sha256-bBzPBAe3L8cRem+iGpzPQzX6qfd/f6YMmpcOogWaOSA="
   },
   "org/jetbrains/kotlin#kotlin-compiler-embeddable/2.0.21": {
    "jar": "sha256-n6jN0d4NzP/hVMmX1CPsa19TzW2Rd+OnepsN4D+xvIE=",
    "pom": "sha256-vUZWpG7EGCUuW8Xhwg6yAp+yqODjzJTu3frH6HyM1bY="
   },
-  "org/jetbrains/kotlin#kotlin-compiler-embeddable/2.1.0": {
-   "jar": "sha256-wbE5pvJRw7mekr76Mmy3XZOgAddMOsYBFVqM2w0lN4M=",
-   "pom": "sha256-AET6RQRvunyoCNmPmJXyWxZRDttTweKCEH2wBtEm1n8="
+  "org/jetbrains/kotlin#kotlin-compiler-embeddable/2.1.10": {
+   "jar": "sha256-OW8ohW8P1wQyCBk5jVlZp4G98iWy3CrALNUkhELr1bg=",
+   "pom": "sha256-bec+IDkYqNyV/5qm5l9QIn2eCFPuh1y0o3I8YDz285I="
   },
   "org/jetbrains/kotlin#kotlin-compiler-runner/2.0.21": {
    "jar": "sha256-COYFvoEGD/YS0K65QFihm8SsmWJcNcRhxsCzAlYOkQQ=",
    "pom": "sha256-+Wdq1JVBFLgc39CR6bW0J7xkkc+pRIRmjWU9TRkCPm0="
   },
-  "org/jetbrains/kotlin#kotlin-compiler-runner/2.1.0": {
-   "jar": "sha256-kVhyyFES31vAjsJaGvXYai0/grHYRTEO7mK+VQjBNJc=",
-   "pom": "sha256-E60b/OpHeNuDNtML2O3wIjk1RHXyxNMond/7WhgyBdU="
+  "org/jetbrains/kotlin#kotlin-compiler-runner/2.1.10": {
+   "jar": "sha256-xC0ODpzkT1zzRP8lJoetKvPt3lhGlQAQI5TRN1E8gq8=",
+   "pom": "sha256-I49shzgP13Q28GBf5yJU7cUFUty5MoLbKFahQZT4s4A="
   },
-  "org/jetbrains/kotlin#kotlin-compose-compiler-plugin-embeddable/2.1.0": {
-   "jar": "sha256-eVY6fQOA9EScl3O2CFQaZ64Q06Nyy1ozVoKqV0h74O8=",
-   "pom": "sha256-U65R+Cq5oPxqmY8TQesL/Qkji+YePm8NlujtGKo2190="
+  "org/jetbrains/kotlin#kotlin-compose-compiler-plugin-embeddable/2.1.10": {
+   "jar": "sha256-L8kYIKTxgZPJkHos4mE78cU18lXOVGzKj24kJK7N6oE=",
+   "pom": "sha256-1crkb37CM+6qGkKGxc1NDqRF1thqMbpZycYbwdTzSm8="
   },
   "org/jetbrains/kotlin#kotlin-daemon-client/2.0.21": {
    "jar": "sha256-Nx6gjk8DaILMjgZP/PZEWZDfREKVuh7GiSjnzCtbwBU=",
    "pom": "sha256-8oY4JGtQVSC/6TXxXz7POeS6VSb6RcjzKsfeejEjdAA="
   },
-  "org/jetbrains/kotlin#kotlin-daemon-client/2.1.0": {
-   "jar": "sha256-F1Hav812tY+Hi5DfamAiQexOTNb+1g4tXCIBxQaEUeM=",
-   "pom": "sha256-Q66+UTV21R9IEpzYXIYNCBPeahzHWRrKfCjlQyz43xs="
+  "org/jetbrains/kotlin#kotlin-daemon-client/2.1.10": {
+   "jar": "sha256-zxinYYIDWuLUjoJZllBSTh4VHnND6KsP0G0GB8QUXNE=",
+   "pom": "sha256-S3sZUpiHwl0qCtdvAWO2k1qrzzRWQyCDOigoQqZJEKA="
   },
   "org/jetbrains/kotlin#kotlin-daemon-embeddable/2.0.21": {
    "jar": "sha256-saCnPFAi+N0FpjjGt2sr1zYYGKHzhg/yZEEzsd0r2wM=",
    "pom": "sha256-jbZ7QN1gJaLtBpKU8sm8+2uW2zFZz+927deEHCZq+/A="
   },
-  "org/jetbrains/kotlin#kotlin-daemon-embeddable/2.1.0": {
-   "jar": "sha256-aqWBvVPDUA44Dku2skB/bSM5EAEvQlNJwu1ajdvinqw=",
-   "pom": "sha256-yFt67Djwo+U80iEmXQgjPZqx8GAJArfT10dU3vhKvxg="
+  "org/jetbrains/kotlin#kotlin-daemon-embeddable/2.1.10": {
+   "jar": "sha256-fvo/pbcG6xvbzapHYWRRm58JwtwWgAGUNTSNOc4kvh0=",
+   "pom": "sha256-MAw4DKEU2HmZEG78T5kRDHrEKxm2utmiSFiwLGzIvbA="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-annotations/2.1.0": {
-   "jar": "sha256-1T6X8OE6N9j6mPtEzWfkXTvPi0J4/b4azR3bzMdA90s=",
-   "pom": "sha256-bByoWWlj8c0SlRruUONMR7PApYiT0g8TgkD1eGxo5L8="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-annotations/2.1.10": {
+   "jar": "sha256-hhPV1T4x5SeS3qFerN2V6F6SSE3AMtZaC4D8OrCiaDo=",
+   "pom": "sha256-gToJLb+aST/lrRx1zy00r3eQYnETzrVkLvSE2PE7kP8="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-api/2.1.0": {
-   "jar": "sha256-vwPWTs/8tm1z/qCZF2jddcvrEZLUfHpIthun98oliFg=",
-   "module": "sha256-mtGWz5pcfYhArZdNaXo6+UmQ7PFt9oHnVakL9Co+pBA=",
-   "pom": "sha256-D/QHPxtldXpqW1zc2Jkbex8bIiuwue4kdxwCL5flmjE="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-api/2.1.10": {
+   "jar": "sha256-rhutPDYWMMZrRBwN6CPI1nLsPSSaw9i2ltH06TaNJno=",
+   "module": "sha256-qfypH2qYul//RE/ydG2QsMfGiVyekxnCyUmbU+pmNds=",
+   "pom": "sha256-GlNAFMLCXyWMs7i+xds8pUcB5iG7xUmp4QG2lH4mHaw="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-api/2.1.0/gradle85": {
-   "jar": "sha256-vwPWTs/8tm1z/qCZF2jddcvrEZLUfHpIthun98oliFg="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-api/2.1.10/gradle85": {
+   "jar": "sha256-rhutPDYWMMZrRBwN6CPI1nLsPSSaw9i2ltH06TaNJno="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-idea-proto/2.1.0": {
-   "jar": "sha256-ltDBaa5+gZGTX3SBRrn2Sh9vJdEhlB4pcU+qqwidqRA=",
-   "pom": "sha256-DsdOPMfHogyk2IYPnSzZZWcOxBmzierQnXEsgdG8YEc="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-idea-proto/2.1.10": {
+   "jar": "sha256-0vcj8UlcfYLj1mbhAKYRAExZKh2NO1zTLmlr6QrILn4=",
+   "pom": "sha256-mnIVKRX/eLdKTOvB3OFLk4UPnTEsPPSreRYQ/sdTmFY="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-idea/2.1.0": {
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-idea/2.1.10": {
    "jar": "sha256-Gn6NQPVJhknnsZleh71zUEh1JUrZytCTuGuBNH6AFRw=",
-   "module": "sha256-yyBoiLM3zFasugC97RGUKwO0YzM/7fJczNdB73Oow+k=",
-   "pom": "sha256-7hIbqjQZtj1fAfKHLm9reT0AdrORt0+AEdq3ltYKA2E="
+   "module": "sha256-+ZK7mjYrAOahF6ugQe7EDYP2hPYw3hMA+t8v2jClYdE=",
+   "pom": "sha256-IY9nplnGzjz9BR+nSbQVLjLlMTssO1Me4XGRtFN2FJk="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-model/2.1.0": {
-   "jar": "sha256-MGgyvJlKBh878/G+WSsjlFBXCASZ59wzxSy2njPRkWQ=",
-   "module": "sha256-/bePoVmhEb+c0MCAI7cox3rr3cuVz9xQX5JqkhitxqE=",
-   "pom": "sha256-ez8Lc9ru4xC3NKeisbDiISoNRoTKDV8kzMyB24tQyHU="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-model/2.1.10": {
+   "jar": "sha256-ZM7lN+LvqAjIr0rCdZHIRfCGHFH7oNBk29dLpN7dg84=",
+   "module": "sha256-RVHiwEMx4WWf25kNvN2ZYG2HNLWkCN8KezuFuMKYTXA=",
+   "pom": "sha256-ijsc4TMDkoEFIUEhBHANqfxhYd50COmp1LZFg4p+EwM="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin/2.1.0": {
-   "module": "sha256-CoRrUSJdKgRD8AUxbLsTGFkfWFWubpVfeGDCW+6dKxc=",
-   "pom": "sha256-6718tqVgai7vnytHtMHUyXS0SQAVOnyds3+Di8+1Qc8="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin/2.1.10": {
+   "module": "sha256-E2mm+exHB1Vh3Cc1x7sd6MmZLZFULnaYkJPb+Fv0mKY=",
+   "pom": "sha256-wt7LThQ0Um66OKV4EKQzWITQsAxy12kSwzKpVWak35A="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin/2.1.0/gradle85": {
-   "jar": "sha256-yq/HEVdjS/eGT0QCb1pj0laIHBzZcRRWMlJmpTuv5yg="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin/2.1.10/gradle85": {
+   "jar": "sha256-jCaugsJNq9Mn2HfSLsNW8md9zdYnFxJ2a2PxNeTdyqI="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugins-bom/2.1.0": {
-   "module": "sha256-qBvZrb07p1oFpsOj7YRuDJKlp6xM6DY89gS08sint1w=",
-   "pom": "sha256-khaxmdmHyraARQqscVyqV1cfimeADjbjcCb49FPB/rE="
+  "org/jetbrains/kotlin#kotlin-gradle-plugins-bom/2.1.10": {
+   "module": "sha256-aN0fMZG0eiTJtyPop9+DbucnRZuw6G09x6H164hK1sY=",
+   "pom": "sha256-062RriLdACJzgzmvHvQMFC/THz4XpI9VsIZEQytA7Ck="
   },
-  "org/jetbrains/kotlin#kotlin-klib-commonizer-api/2.1.0": {
-   "jar": "sha256-Bfy0J5ONbiN5qEMLtmE6sv4gidBX4GRTDnIluGTPnjc=",
-   "pom": "sha256-buJhuTk8zWSe857+pzvvLpjkbK7VYiAI3t12nkzYd+s="
+  "org/jetbrains/kotlin#kotlin-klib-commonizer-api/2.1.10": {
+   "jar": "sha256-G+wqyVJiA0voFoeToFQU7lYozB4oxIeyXV+XSc5y2ls=",
+   "pom": "sha256-+k+PHiJyweeF4c2eVOiyLq00B4a8x0uKx2C2MzUDVrY="
   },
-  "org/jetbrains/kotlin#kotlin-native-utils/2.1.0": {
-   "jar": "sha256-xDlv66bQokq3F0JrNkGOlFt80PUNd8hmUk8mZ2+WhDk=",
-   "pom": "sha256-6NQQ9zbPrKL7J3uY5KJ5bw5UTh4JagBDhce+/OUx7gE="
+  "org/jetbrains/kotlin#kotlin-native-utils/2.1.10": {
+   "jar": "sha256-L8Behn3ERw9lhR0WJjSY+xfdyxglErg9FeF4gVngomo=",
+   "pom": "sha256-lhBo1LVVnBlUAEVoCRoJUJdsZVz391Fh9v4kIqy12rQ="
   },
   "org/jetbrains/kotlin#kotlin-reflect/1.6.10": {
    "jar": "sha256-MnesECrheq0QpVq+x1/1aWyNEJeQOWQ0tJbnUIeFQgM=",
@@ -3132,52 +3173,52 @@
    "jar": "sha256-nBEfjQit5FVWYnLVYZIa3CsstrekzO442YKcXjocpqM=",
    "pom": "sha256-lbLpKa+hBxvZUv0Tey5+gdBP4bu4G3V+vtBrIW5aRSQ="
   },
-  "org/jetbrains/kotlin#kotlin-script-runtime/2.1.0": {
-   "jar": "sha256-FaK4IRnp8UXqAoApvTEWZYRkikGRV8IJSMEk+jPUDlA=",
-   "pom": "sha256-8zMvwPXpYvau/gosCNPE16s1sToF2shMS8aRTibtJ80="
+  "org/jetbrains/kotlin#kotlin-script-runtime/2.1.10": {
+   "jar": "sha256-4kTA5/ZkERdV8ubpd4Ybcabro7T0UWJwSDPkbfqIOug=",
+   "pom": "sha256-zSWhAsEny99KW5n1M2pYSwyNR1zPzDUCya2LpelH2zc="
   },
   "org/jetbrains/kotlin#kotlin-scripting-common/2.0.21": {
    "jar": "sha256-+H3rKxTQaPmcuhghfYCvhUgcApxzGthwRFjprdnKIPg=",
    "pom": "sha256-hP6ezqjlV+/6iFbJAhMlrWPCHZ0TEh6q6xGZ9qZYZXU="
   },
-  "org/jetbrains/kotlin#kotlin-scripting-common/2.1.0": {
-   "jar": "sha256-0+vhVpnsGn+2w7X6k562uIizJz5sBZfSwuOqoORq+kU=",
-   "pom": "sha256-qysj8Mty7AQsK4CPsYmFp+vnWmWqoAUnlp6UMlxsAGs="
+  "org/jetbrains/kotlin#kotlin-scripting-common/2.1.10": {
+   "jar": "sha256-R3VyCGt1QtldsIyGY3rA7bm/DWsiq5uhNA5BoEiUEHk=",
+   "pom": "sha256-D/eXewgtbVneBV+q/2ACZVjJxZxllzsDnRG3i0SvEko="
   },
   "org/jetbrains/kotlin#kotlin-scripting-compiler-embeddable/2.0.21": {
    "jar": "sha256-JBPCMP3YzUfrvronPk35TPO0TLPsldLLNUcsk3aMnxw=",
    "pom": "sha256-1Ch6fUD4+Birv3zJhH5/OSeC0Ufb7WqEQORzvE9r8ug="
   },
-  "org/jetbrains/kotlin#kotlin-scripting-compiler-embeddable/2.1.0": {
-   "jar": "sha256-sqvG2VnJFa+Soomu0UpTDq8J5IYT8oPaCk6NNEQ0D8M=",
-   "pom": "sha256-y/rs2waTmDq1tq6rXnCBOWn5miOccxxG+PdATAVdcic="
+  "org/jetbrains/kotlin#kotlin-scripting-compiler-embeddable/2.1.10": {
+   "jar": "sha256-SeX8hK2b5s5TGUZrOKFxfUGh4jDZ4k2yb6xIse6sSo0=",
+   "pom": "sha256-isI7V2FoDl5lZHicZMvxEP5JWXp3JNqGQCRTLfUNrco="
   },
   "org/jetbrains/kotlin#kotlin-scripting-compiler-impl-embeddable/2.0.21": {
    "jar": "sha256-btD6W+slRmiDmJtWQfNoCUeSYLcBRTVQL9OHzmx7qDM=",
    "pom": "sha256-0ysb8kupKaL6MqbjRDIPp7nnvgbON/z3bvOm3ITiNrE="
   },
-  "org/jetbrains/kotlin#kotlin-scripting-compiler-impl-embeddable/2.1.0": {
-   "jar": "sha256-ipAEBgErpe2oklhWJT9yI1RR2zh/DOUO0x1lXJ5cZtY=",
-   "pom": "sha256-i1SasqratJ02m/6PGAb3H/mP+voVcGcq2PeosBsjbHs="
+  "org/jetbrains/kotlin#kotlin-scripting-compiler-impl-embeddable/2.1.10": {
+   "jar": "sha256-16kVX3BT+b4c4TX5/8QW4RaLsj0VCeslYoVHP9Of/4A=",
+   "pom": "sha256-FkJ9B0RZDHhkH9RywRNEvkBbBcA8CNmnIES/7djRzMg="
   },
   "org/jetbrains/kotlin#kotlin-scripting-jvm/2.0.21": {
    "jar": "sha256-iEJ/D3pMR4RfoiIdKfbg4NfL5zw+34vKMLTYs6M2p3w=",
    "pom": "sha256-opCFi++0KZc09RtT7ZqUFaKU55um/CE8BMQnzch5nA0="
   },
-  "org/jetbrains/kotlin#kotlin-scripting-jvm/2.1.0": {
-   "jar": "sha256-xaIbbQfvZ3lwsyj56/8RUoIoXmLIX6GGboTk1746RKM=",
-   "pom": "sha256-8N08HIqLHcJYtWZmii29d37ZrUjMr6YOwXUkgLVNNHo="
+  "org/jetbrains/kotlin#kotlin-scripting-jvm/2.1.10": {
+   "jar": "sha256-lUZtpQ9CjAG9g2WE0wxVpomGHJOz2Xd4dKY2PRnPLdw=",
+   "pom": "sha256-/+onoApjoxX6ZoDQckI0xttuSJO4uGA6UmuNYuW+jc0="
   },
-  "org/jetbrains/kotlin#kotlin-serialization-compiler-plugin-embeddable/2.1.0": {
-   "jar": "sha256-xgMvL4eprornrTAZh74XMsbKz6y2Driad0CP5bLef8U=",
-   "pom": "sha256-hBXtj1vccUgq1gTpvhTJhO7A95R+F1a0RT0cimZDoCw="
+  "org/jetbrains/kotlin#kotlin-serialization-compiler-plugin-embeddable/2.1.10": {
+   "jar": "sha256-wmiXj3IPHb45b0y40mVpQCFcHAcoIDjlm4R0wKOENog=",
+   "pom": "sha256-trVmGJG3SPEroZBMacUIoFm2HH2cg+CnVbvfmOTYrhs="
   },
-  "org/jetbrains/kotlin#kotlin-serialization/2.1.0": {
-   "module": "sha256-p6PLJcCt5N311mXXiZTmkzoF5KZeyyzDQ3q9aVzsgy4=",
-   "pom": "sha256-XeeV28KrGyAGQtSyxW6Tdltp7c4n/ZA7ODo35Jsaoo8="
+  "org/jetbrains/kotlin#kotlin-serialization/2.1.10": {
+   "module": "sha256-lOQv7nHHGThWVRVaL6igF3tPvp0aqI4IGhJZXWIYo4s=",
+   "pom": "sha256-fCvTT2DXq7Vr6LoRPwIavOlj0o81OMRhEERIAOuKkQY="
   },
-  "org/jetbrains/kotlin#kotlin-serialization/2.1.0/gradle85": {
-   "jar": "sha256-Dw5Y8c/Oa+8JwolKdIIRhoWNY/sORIw6JER5PZcjO70="
+  "org/jetbrains/kotlin#kotlin-serialization/2.1.10/gradle85": {
+   "jar": "sha256-MWCNdmHGw/o91kfXUR8ajloLrK8WdM16GJOWZQP0lWs="
   },
   "org/jetbrains/kotlin#kotlin-stdlib-common/1.6.10": {
    "pom": "sha256-91ryF83Y3Z4HseDgGAhKMgkqCRo5C3P+qmV+xE5c8JQ="
@@ -3190,9 +3231,9 @@
    "module": "sha256-b134r2M2AKa5z7D8x2SvPVEZ83Zndne5G2rugWsdMKs=",
    "pom": "sha256-X0As+413MZW5ZwUBJMnom1+EsXJGThiUkpeJv1xMLyk="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib-common/2.1.0": {
-   "module": "sha256-K5pa54X4UTqT+M7D9uXgf4sXZvhJezpIfzRBolHWdWM=",
-   "pom": "sha256-Sp2nqeUpW9VC1YY8rgNfevnKEB8iXEoIkcPS343CqA0="
+  "org/jetbrains/kotlin#kotlin-stdlib-common/2.1.10": {
+   "module": "sha256-fgul3UlZnOJ2woa+M0hY8lEoSiD3bbm8D12g+8mbtfU=",
+   "pom": "sha256-u8xfrT9+3ktGnUnbpsA+GZMTNlW16BcTteahvt0c60I="
   },
   "org/jetbrains/kotlin#kotlin-stdlib-jdk7/1.3.72": {
    "pom": "sha256-nVoT2avDNEXhNm0livCnfkLwGUWs73wJF7nVOYVOL84="
@@ -3256,50 +3297,50 @@
    "module": "sha256-gf1tGBASSH7jJG7/TiustktYxG5bWqcpcaTd8b0VQe0=",
    "pom": "sha256-/LraTNLp85ZYKTVw72E3UjMdtp/R2tHKuqYFSEA+F9o="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib/2.1.0": {
-   "jar": "sha256-1vkbew8wbMopn+x0+3w05IdNb17FuSWgtN4hkB4RnD8=",
-   "module": "sha256-3PvI6L8yzWen763ZHTEVK86YcJEdbsUIePT9tuA+cOI=",
-   "pom": "sha256-E05IwXeWwcECfsvmyfHHXHkvU1mHq4nh4d2kP4w2b14="
+  "org/jetbrains/kotlin#kotlin-stdlib/2.1.10": {
+   "jar": "sha256-XyrByo3Is3o/QxTnFtNpaevwInp1GB0yaZ0Kj2RbHCE=",
+   "module": "sha256-jSwdcXxzVG1WOC0TbIZQtZpxWZQBciY4GJNKzkTLBI0=",
+   "pom": "sha256-SSISHT8LxgzkB/Ny3kLQKgt+lOddDD0VCLaDVyHySe8="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib/2.1.0/all": {
+  "org/jetbrains/kotlin#kotlin-stdlib/2.1.10/all": {
    "jar": "sha256-p0EvZtcbzSchw5gweXL7tflAn5RWQ+7gXRCAsomjOcs="
   },
-  "org/jetbrains/kotlin#kotlin-tooling-core/2.1.0": {
+  "org/jetbrains/kotlin#kotlin-tooling-core/2.1.10": {
    "jar": "sha256-QXbGEgmMuS3zikhf+LEKqiSrtAD2ENSPUIiusHyAAsg=",
-   "pom": "sha256-paTp9UpBPNssHRQMNJtVn2hLDaiwIWoKVkUgbz/Fga8="
+   "pom": "sha256-o9KW5sNBKQy36ihbNCnXjSwiEtow339G2UcV80D1JJ4="
   },
-  "org/jetbrains/kotlin#kotlin-util-io/2.1.0": {
-   "jar": "sha256-ABpQ2z2gqJqVTbYV/LDj9KgaU0HUBwYOqIyTVvEPI+E=",
-   "pom": "sha256-7FVyA9kkijcB4WZaJWzx6RaRcz2V/fLxjznoqOyTx6E="
+  "org/jetbrains/kotlin#kotlin-util-io/2.1.10": {
+   "jar": "sha256-RLWV7VtKEqqn3Wv4zYtWA+Eu3U0ykhkRPlJoX4xD7co=",
+   "pom": "sha256-yjmmo1CjkEEvKF9UWcl5rbkkkIeTBkmOTjdYwxLT+is="
   },
-  "org/jetbrains/kotlin#kotlin-util-klib-metadata/2.1.0": {
-   "jar": "sha256-GopYl0Ey2/CBkzNqRck1B0mhr0iWZ6GZ2j67OohJkH0=",
-   "pom": "sha256-4ykyJXbcHKjL4go6/k/R9XJNo7lTSbVTjNA7GE/5ccI="
+  "org/jetbrains/kotlin#kotlin-util-klib-metadata/2.1.10": {
+   "jar": "sha256-obxgwmV1SpF06sB7JG7jtsyz4nhWoS8OXtAaJoc6DF4=",
+   "pom": "sha256-r0E3VoZzMQsOlRpGSN0JqJuY5cI5Cl2O7p5Hb7tCRT8="
   },
-  "org/jetbrains/kotlin#kotlin-util-klib/2.1.0": {
-   "jar": "sha256-YmCjDodqFi2CaPqv9qotRR57ugCKA1IgdXkqTnGmHCk=",
-   "pom": "sha256-nr+7xzE39NGYg9+QklWtv8bRPY+n7J70cGajtojJbNw="
+  "org/jetbrains/kotlin#kotlin-util-klib/2.1.10": {
+   "jar": "sha256-wfBzMVzvkLaPI+vtaEfWfxny+ALR3URtNkTBryhAKHY=",
+   "pom": "sha256-aXGWCNsaiYCD5kOr5GR7lS471tQKxS74Gn8xZswO34A="
   },
-  "org/jetbrains/kotlin/android#org.jetbrains.kotlin.android.gradle.plugin/2.1.0": {
-   "pom": "sha256-Cx1+m3v51puRxrGHtV0d/A69iWVn79G/4rQeSM85EDo="
+  "org/jetbrains/kotlin/android#org.jetbrains.kotlin.android.gradle.plugin/2.1.10": {
+   "pom": "sha256-C3vagm0mpD0J7bwu4H3ub9XohxpSptvZYuKVgK5Axoo="
   },
-  "org/jetbrains/kotlin/jvm#org.jetbrains.kotlin.jvm.gradle.plugin/2.1.0": {
-   "pom": "sha256-GmMFQT4RFy8kcc/9rZcHWLeY6xcxhcMkzhcCtOZF+Sc="
+  "org/jetbrains/kotlin/jvm#org.jetbrains.kotlin.jvm.gradle.plugin/2.1.10": {
+   "pom": "sha256-ZeQcdCx+bntc5pEXF/23xNIMpDcqFKSYFis2OljR5dA="
   },
-  "org/jetbrains/kotlin/kapt#org.jetbrains.kotlin.kapt.gradle.plugin/2.1.0": {
-   "pom": "sha256-JsaeW1s8ScdI8UdV4rwE+aOw+gtbFWQF4L/uzpU8AnE="
+  "org/jetbrains/kotlin/kapt#org.jetbrains.kotlin.kapt.gradle.plugin/2.1.10": {
+   "pom": "sha256-DUmjkkxWv9dmrd2/Jhhh8oLUisdzNZ1+bN5mCz6P0Fs="
   },
-  "org/jetbrains/kotlin/multiplatform#org.jetbrains.kotlin.multiplatform.gradle.plugin/2.1.0": {
-   "pom": "sha256-ow8mmGLeBOnYYIL4TSv6liuZ0Pzpr33DphkWYPYMEXA="
+  "org/jetbrains/kotlin/multiplatform#org.jetbrains.kotlin.multiplatform.gradle.plugin/2.1.10": {
+   "pom": "sha256-6ijf40gcx4j6xH3MUqH1+YZFN9KxTJ1IdHqv/RbtN/c="
   },
-  "org/jetbrains/kotlin/plugin/compose#org.jetbrains.kotlin.plugin.compose.gradle.plugin/2.1.0": {
-   "pom": "sha256-2zveJt4+p0MwhhY2RKV1DigKFUCZDjDxrpn+gPLV8WA="
+  "org/jetbrains/kotlin/plugin/compose#org.jetbrains.kotlin.plugin.compose.gradle.plugin/2.1.10": {
+   "pom": "sha256-ogXkMyTJck5KGnUClqKA675KsVbvJyljXdsBvBGuJ2Y="
   },
-  "org/jetbrains/kotlin/plugin/parcelize#org.jetbrains.kotlin.plugin.parcelize.gradle.plugin/2.1.0": {
-   "pom": "sha256-m/mbezJLKbGWvDbc3Pg4zSMP9TvBX1H0hM4fjJW88A4="
+  "org/jetbrains/kotlin/plugin/parcelize#org.jetbrains.kotlin.plugin.parcelize.gradle.plugin/2.1.10": {
+   "pom": "sha256-XVC8fUKrUt7z5YlfM7HNJFeNfLx6nexKt8wu7S69OtA="
   },
-  "org/jetbrains/kotlin/plugin/serialization#org.jetbrains.kotlin.plugin.serialization.gradle.plugin/2.1.0": {
-   "pom": "sha256-BbmQ0B0zwvTMhinGVQ0QzLA8G4kjF8xkn3iU+sMkDP4="
+  "org/jetbrains/kotlin/plugin/serialization#org.jetbrains.kotlin.plugin.serialization.gradle.plugin/2.1.10": {
+   "pom": "sha256-WNEd7mRzBgHy+guQDSYwXzJrEOmMRyN1BXnjCiPHYRA="
   },
   "org/jetbrains/kotlinx#atomicfu-jvm/0.23.2": {
    "jar": "sha256-EB/0P/Vj/KFnr1remMO2m/VpAQ6rdFATuE2JVQNNOzw=",
@@ -3335,9 +3376,6 @@
   "org/jetbrains/kotlinx#kotlinx-coroutines-bom/1.6.4": {
    "pom": "sha256-qyYUhV+6ZqqKQlFNvj1aiEMV/+HtY/WTLnEKgAYkXOE="
   },
-  "org/jetbrains/kotlinx#kotlinx-coroutines-bom/1.9.0": {
-   "pom": "sha256-vqVRHpAB8sWTq1CA3xMbIZq14ghcxZec5YPqzUlG/Xg="
-  },
   "org/jetbrains/kotlinx#kotlinx-coroutines-core-jvm/1.10.1": {
    "jar": "sha256-BpxZiGMyMOB07A05Mh7DzapFR8SekLqTbGPY/JHIwA0=",
    "module": "sha256-GN1lRl7IDQ5uXXGBi/EZLvSBfPXSASgrW5sbcTrHlpo=",
@@ -3362,10 +3400,6 @@
    "module": "sha256-Z53VZCkanbzH7lbmZCzzqdB7BXGWj9lN5BachzJ/i8U=",
    "pom": "sha256-UqJfb2ZMxFkJQmTVEDOeVYOqyQJ/DqqqPXA1XHVQkkY="
   },
-  "org/jetbrains/kotlinx#kotlinx-coroutines-slf4j/1.9.0": {
-   "module": "sha256-ki7Xf8+ELN0KiwAi3bcPQdynPhc/WU5r/VkrTQONY64=",
-   "pom": "sha256-LSRGR7/SJOKyCV/J6RqLGoUCwIpbaU0O1tCHdNmVsLE="
-  },
   "org/jetbrains/kotlinx#kotlinx-coroutines-swing/1.10.1": {
    "jar": "sha256-qOh6sO902a8KkWo3y3UtfCrrYhHyXWI3mYI1nJZWHdo=",
    "module": "sha256-P8dvci/OUdZsWememwHmFMozLBpiW1j1/7H/ZvoBGgA=",
@@ -3381,25 +3415,25 @@
    "module": "sha256-ZoDoXgAKb/ckfN38YkZyPzlXCWzT7qCp9/Qqumlzaug=",
    "pom": "sha256-Wx4Ylt2DYUnbnUuSIRXKxiIrDKKIm1VDTbi+hOI0wUs="
   },
-  "org/jetbrains/kotlinx#kotlinx-io-bytestring-jvm/0.5.4": {
-   "jar": "sha256-H8luGbRFOH28SRg9DMYjxaYb+kfIbPgar1r/SEUVT6s=",
-   "module": "sha256-D6a3n1wQfnNp/IMquGDLY1Ac96oH/ovZTRUTzmFOAoc=",
-   "pom": "sha256-DMAsF8sJSA/qlURmv8/O+JYq6+AuV+35tHZ0ZEek1eQ="
+  "org/jetbrains/kotlinx#kotlinx-io-bytestring-jvm/0.6.0": {
+   "jar": "sha256-uqd6eD1wpmr4jWiYodSXHkqoTmKyZBgFc3m98J+1uto=",
+   "module": "sha256-Tw2oHhXO+zujubirjmHoaoLtZd2N3S46cF2Euybr/Oo=",
+   "pom": "sha256-dQpt9xYR1MMAN+mCfSOVSSkKRuDBQBBoi4FM2ZZyG8c="
   },
-  "org/jetbrains/kotlinx#kotlinx-io-bytestring/0.5.4": {
+  "org/jetbrains/kotlinx#kotlinx-io-bytestring/0.6.0": {
    "jar": "sha256-jMGXmjmiO2RLGRCjv22efNg4aGSKDb3auRs44DxfTBk=",
-   "module": "sha256-npefmLnoEmKwjAHFosKwBSEwE9SigNR1nBkEYFvcZ3c=",
-   "pom": "sha256-bKYOZ58tAJw94jCnSaYwqxi8Z+YAoj+4d4xPu820thQ="
+   "module": "sha256-aO+bxmrpVPRzxZ9R679Ywdewb9b/9zNd0/s9JPipOQA=",
+   "pom": "sha256-I1NofPyzbJCaW8T08LUj0wv2WuXI34CsxW6enFJb528="
   },
-  "org/jetbrains/kotlinx#kotlinx-io-core-jvm/0.5.4": {
-   "jar": "sha256-3DWHwSeVrwEjFZHA7wmkE538qBE8KYknO5a5WABoU8M=",
-   "module": "sha256-PTizMz62XBMqfFZuAxDfoJEw2t+SirkjBHAstPFmjbE=",
-   "pom": "sha256-Diy3MY4zyA2U8M/EyEn8YsXLzQwxYOyhojm2ebn+dXM="
+  "org/jetbrains/kotlinx#kotlinx-io-core-jvm/0.6.0": {
+   "jar": "sha256-QlI8gII9Me9Z+uQsklLvHTsRicqdPMOt/UAqKdBj5v8=",
+   "module": "sha256-tZuXjCxEJJpnRkGmlONaKs7LqBLah9NlpRZzQqjKU0c=",
+   "pom": "sha256-3DNkYsj1BEkGHNRdXLHI9oC+VEGqgQ6UQR/4GQmdT2s="
   },
-  "org/jetbrains/kotlinx#kotlinx-io-core/0.5.4": {
-   "jar": "sha256-7XupL4/u1v8jBKsvd4DYf4HITxVfce9zwfhsW/mM8EM=",
-   "module": "sha256-3j/q85vfcKlbT85FjMMI6MNzfPl/rIcvSbT26/VXdgU=",
-   "pom": "sha256-ot/XmJrts7onKtrlmPfuuDTmnhVNSuylMFYwwY+K9CU="
+  "org/jetbrains/kotlinx#kotlinx-io-core/0.6.0": {
+   "jar": "sha256-otY5Q+xpNpUevkpM1Mld5Q1wNPqTrJUHeFk80AJAfTo=",
+   "module": "sha256-FIX7aljyQWnRr3PEFDAiUKx4u0axpD4Csa4hILKhJPA=",
+   "pom": "sha256-QIZ+EY9KW7uz291WZ3DY8Yu07w02MtyE+WyZ+2vD6oE="
   },
   "org/jetbrains/kotlinx#kotlinx-serialization-bom/1.6.2": {
    "pom": "sha256-ew4dde6GIUmc+VQwyhL9qjL0p/kg1cMBv+lfoYfyczc="
@@ -3538,9 +3572,9 @@
    "module": "sha256-9+2+Z/IgQnCMQQq8VHQI5cR29An1ViNqEXkiEnSi7S0=",
    "pom": "sha256-5nRZ1IgkJKxjdPQNscj0ouiJRrNAugcsgL6TKivkZE0="
   },
-  "org/junit#junit-bom/5.11.2": {
-   "module": "sha256-iDoFuJLxGFnzg23nm3IH4kfhQSVYPMuKO+9Ni8D1jyw=",
-   "pom": "sha256-9I6IU4qsFF6zrgNFqevQVbKPMpo13OjR6SgTJcqbDqI="
+  "org/junit#junit-bom/5.11.4": {
+   "module": "sha256-qaTye+lOmbnVcBYtJGqA9obSd9XTGutUgQR89R2vRuQ=",
+   "pom": "sha256-GdS3R7IEgFMltjNFUylvmGViJ3pKwcteWTpeTE9eQRU="
   },
   "org/junit#junit-bom/5.9.2": {
    "module": "sha256-qxN7pajjLJsGa/kSahx23VYUtyS6XAsCVJdyten0zx8=",
diff --git a/pkgs/by-name/ke/keyguard/package.nix b/pkgs/by-name/ke/keyguard/package.nix
index 1cdfd8189c27..3e57f8780059 100644
--- a/pkgs/by-name/ke/keyguard/package.nix
+++ b/pkgs/by-name/ke/keyguard/package.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "keyguard";
-  version = "1.7.6";
+  version = "1.10.0";
 
   src = fetchFromGitHub {
     owner = "AChep";
     repo = "keyguard-app";
-    tag = "r20250128";
-    hash = "sha256-/z7ihmZecIc7Wjd2M9aHcSFYyg2YsWiC9Ia09Ey42qQ=";
+    tag = "r20250216";
+    hash = "sha256-hTWHy7A59Xu2h5POo0nFNF7PrRNj1LU6WhcQKXsRGS8=";
   };
 
   postPatch = ''
