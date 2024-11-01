From: "rczb" <rc-zb@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docbook-xsltng: init at 2.5.0
Date: Fri, 01 Nov 2024 07:23:55 +0000
Message-ID: <352804.patch.e48474431b68@nixpkgs.nixlore.dev>
In-Reply-To: <352804@nixpkgs.nixlore.dev>
References: <352804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352804/commits/e48474431b680e05f24ec462fdd67f847a430534
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/docbook-xsltng/deps.json     | 239 +++++++++++++++++++
 pkgs/by-name/do/docbook-xsltng/manifest.json |  14 ++
 pkgs/by-name/do/docbook-xsltng/package.nix   | 160 +++++++++++++
 pkgs/by-name/do/docbook-xsltng/update.py     | 128 ++++++++++
 4 files changed, 541 insertions(+)
 create mode 100644 pkgs/by-name/do/docbook-xsltng/deps.json
 create mode 100644 pkgs/by-name/do/docbook-xsltng/manifest.json
 create mode 100644 pkgs/by-name/do/docbook-xsltng/package.nix
 create mode 100755 pkgs/by-name/do/docbook-xsltng/update.py

diff --git a/pkgs/by-name/do/docbook-xsltng/deps.json b/pkgs/by-name/do/docbook-xsltng/deps.json
new file mode 100644
index 000000000000..fd6ca3a17945
--- /dev/null
+++ b/pkgs/by-name/do/docbook-xsltng/deps.json
@@ -0,0 +1,239 @@
+{
+ "!comment": "This is a nixpkgs Gradle dependency lockfile. For more details, refer to the Gradle section in the nixpkgs manual.",
+ "!version": 1,
+ "https://plugins.gradle.org/m2": {
+  "com/nwalsh/gradle/relaxng#relaxng-gradle/0.10.5": {
+   "jar": "sha256-VAbWi2WRvy53M+k3PQFQXjtYHuQrTWFBRZV/Vy9TBm4=",
+   "module": "sha256-+EfXSUZQVXWEcCES6nrzUBkA9/snGUGw6fvyxCjirEE=",
+   "pom": "sha256-t8rwXpoh8emkSay5a6//Lau9f3UtJQmkOqoiLF+WirA="
+  },
+  "com/nwalsh/gradle/saxon#saxon-gradle/0.10.6": {
+   "jar": "sha256-ek045CPscyDNfrgbOQAOwCCylTmmPniXKsQ2EuzwkZE=",
+   "module": "sha256-4Pc/LEksb4kY10nCsr7oOzkbh/STTanfDsOVnKj6HoQ=",
+   "pom": "sha256-LLQXt0BnlODLON3N9vx7DKKIc5LdQDEbZ4IzOt3e078="
+  },
+  "de/undercouch/download#de.undercouch.download.gradle.plugin/4.0.4": {
+   "pom": "sha256-4uin3StdVy1lLQX4TaDr+zI2dMKDzyA+NLRM6m8RQv4="
+  }
+ },
+ "https://repo.maven.apache.org/maven2": {
+  "com/adobe/xmp#xmpcore/6.1.11": {
+   "jar": "sha256-j3AzxXm5n6DZ1t3LlEiHW15LV3w1AAInjORpl9Z4tzc=",
+   "pom": "sha256-cZEYGCECwlM+kqL2fANRAmTmFgVxpzishj51cSQXMj0="
+  },
+  "com/drewnoakes#metadata-extractor/2.18.0": {
+   "jar": "sha256-R4k2H9Bji9skFVS3oMyuIF7SOWl+K3D6nK2t7WmEtWU=",
+   "pom": "sha256-p9E4Id81LFQz1QjswN6KDwSWOE6kggfYEhR8pZgqFZ4="
+  },
+  "com/google/code/findbugs#jsr305/3.0.2": {
+   "jar": "sha256-dmrSoHg/JoeWLIrXTO7MOKKLn3Ki0IXuQ4t4E+ko0Mc=",
+   "pom": "sha256-GYidvfGyVLJgGl7mRbgUepdGRIgil2hMeYr+XWPXjf4="
+  },
+  "com/google/errorprone#error_prone_annotations/2.11.0": {
+   "jar": "sha256-chy5GEK0b6BWhH0QTVIlyLjh6LYiY7mTBR4eWgE3t+w=",
+   "pom": "sha256-AmHKAfLS6awq4uznXULFYyOzhfspS2vJQ/Yu9Okt3wg="
+  },
+  "com/google/errorprone#error_prone_parent/2.11.0": {
+   "pom": "sha256-goPwy0TGJKedMwtv2AuLinFaaLNoXJqVHD3oN9RUBVE="
+  },
+  "com/google/guava#failureaccess/1.0.1": {
+   "jar": "sha256-oXHuTHNN0tqDfksWvp30Zhr6typBra8x64Tf2vk2yiY=",
+   "pom": "sha256-6WBCznj+y6DaK+lkUilHyHtAopG1/TzWcqQ0kkEDxLk="
+  },
+  "com/google/guava#guava-parent/26.0-android": {
+   "pom": "sha256-+GmKtGypls6InBr8jKTyXrisawNNyJjUWDdCNgAWzAQ="
+  },
+  "com/google/guava#guava-parent/31.1-jre": {
+   "pom": "sha256-RDliZ4O0StJe8F/wdiHdS7eWzE608pZqSkYf6kEw4Pw="
+  },
+  "com/google/guava#guava/31.1-jre": {
+   "jar": "sha256-pC7cnKt5Ljn+ObuU8/ymVe0Vf/h6iveOHWulsHxKAKs=",
+   "pom": "sha256-kZPQe/T2YBCNc1jliyfSG0TjToDWc06Y4hkWN28nDeI="
+  },
+  "com/google/guava#listenablefuture/9999.0-empty-to-avoid-conflict-with-guava": {
+   "jar": "sha256-s3KgN9QjCqV/vv/e8w/WEj+cDC24XQrO0AyRuXTzP5k=",
+   "pom": "sha256-GNSx2yYVPU5VB5zh92ux/gXNuGLvmVSojLzE/zi4Z5s="
+  },
+  "com/google/j2objc#j2objc-annotations/1.3": {
+   "jar": "sha256-Ia8wySJnvWEiwOC00gzMtmQaN+r5VsZUDsRx1YTmSns=",
+   "pom": "sha256-X6yoJLoRW+5FhzAzff2y/OpGui/XdNQwTtvzD6aj8FU="
+  },
+  "com/ibm/icu#icu4j/72.1": {
+   "jar": "sha256-PfVyskCmjRO1zXeK0jk+iF0mQRQ0zY8JisWYfqLmTOM=",
+   "pom": "sha256-Pe8rKa9KGa2AXLFTBWklqJqQP5L77hre4S7S/BTETug="
+  },
+  "com/jayway/jsonpath#json-path-assert/2.8.0": {
+   "jar": "sha256-XeYwXm4d9PTBrWA/HXrCOUtHTHZ7gWVwGkkmQ6w0pWo=",
+   "module": "sha256-on3a9uvwrCdAO1zHSzpHf2XM8jZHIw658KaYdGTSPhw=",
+   "pom": "sha256-wmZa1YSOc1P5NFeRPDaSP7KrmmeClBVurS8zYLsm8e8="
+  },
+  "com/jayway/jsonpath#json-path/2.8.0": {
+   "jar": "sha256-lgFwfpXNefuYVwoB6oz7hXtc3pSHRNbg7fczwRACyVs=",
+   "module": "sha256-Gd2nGw5Nkzg2gL5V6onJbcJvwty+HxSmRGkzl1Ht7JE=",
+   "pom": "sha256-qVFEN6Q9GHRBFdQ+uVqiD2jDyH4WWqZvVk8+GIBO5mA="
+  },
+  "com/nwalsh#sinclude/5.2.4": {
+   "jar": "sha256-rljIBFFg8hUirkKO9JjGT+EKbO29oTxnSucMmplj3uE=",
+   "module": "sha256-BA7mQ/seoi7c2GHeo5BnYQ8Ka9HB5267LIvFk+y5Fm4=",
+   "pom": "sha256-1jLRLcQ7nug72z9A/mSxbsWWx0eKL6vMgAnQ4OE2JXc="
+  },
+  "com/twelvemonkeys#twelvemonkeys/3.9.4": {
+   "pom": "sha256-gOzTBd8tVuolgm89azuQc6gopH6WUu8FZKOPHzt3VSc="
+  },
+  "com/twelvemonkeys/common#common-image/3.9.4": {
+   "jar": "sha256-pfQZkdJJLyjOTwS4Kr//uJ9f+p38h/TljxDVJuW6SoM=",
+   "pom": "sha256-8e4RuOVYMAMujk1Zi2EoHjXnZ0+N2adwFGpxOaDOPkE="
+  },
+  "com/twelvemonkeys/common#common-io/3.9.4": {
+   "jar": "sha256-zHwnlHvyGnX7w9YT55vdhhmQjme4jMfXMJGlWHbk/Tg=",
+   "pom": "sha256-CsHg6dQkTPzshRxVmIXUi4RZGGEQh63lSc3V1e6rsWI="
+  },
+  "com/twelvemonkeys/common#common-lang/3.9.4": {
+   "jar": "sha256-pSG3l9WPZbgPqMo2XZWRFiJAjKsiD9XYUhaYBfZArL0=",
+   "pom": "sha256-mS8V1Ni9Bv+g5GYY7FV5wqvSizgmDLPljY3wGJ4YjJM="
+  },
+  "com/twelvemonkeys/common#common/3.9.4": {
+   "pom": "sha256-eMLMiO9JfTKBbZrtHWZ0YYWwk4ANvICJDFJqweuwWQE="
+  },
+  "com/twelvemonkeys/imageio#imageio-core/3.9.4": {
+   "jar": "sha256-JEhDp7yOz277IKpfgX6Xet2vs/awznA5Oz5tEQlZH64=",
+   "pom": "sha256-bkmhULWKTlKRmufie0l2KCI1JF44gdqMTuPipOj7eBc="
+  },
+  "com/twelvemonkeys/imageio#imageio-jpeg/3.9.4": {
+   "jar": "sha256-zclezeU7ASd0eQ6tAgh5r2x2koyNjgvkuWRSiTfsG30=",
+   "pom": "sha256-XG8gTh0u/k7oJI4eE7NxJFUXVVppK7vbQUlrL3nBVlA="
+  },
+  "com/twelvemonkeys/imageio#imageio-metadata/3.9.4": {
+   "jar": "sha256-WAozT44gyZ/5En+psAIrDwKpgbRuazjg3zkwUjKaYyQ=",
+   "pom": "sha256-VmIGSg5hQybZFjeDeRi/kdT9MiDN7yN5N/xQojyZLtU="
+  },
+  "com/twelvemonkeys/imageio#imageio/3.9.4": {
+   "pom": "sha256-q24dY2m5UtPiKwv8mmZYbKRhYX3oMEjDVQBp398INyo="
+  },
+  "de/undercouch#gradle-download-task/4.0.4": {
+   "jar": "sha256-IqhYj4PN7BZj+PqQDgyY0pccNWgLxcO8NIAjIpVZVfQ=",
+   "pom": "sha256-fgfxj50/Dde6h2IwlcFDTipraiFZO9Psw6FOQRkNBmw="
+  },
+  "isorelax#isorelax/20030108": {
+   "jar": "sha256-NCcVJDHPf5Z/kuaeXKwWFHxdj7S05ainL1KReI78/4w=",
+   "pom": "sha256-ug/b8qvT+5HXid/DGfVCwbiy1db042K6D5PcR79i9eY="
+  },
+  "junit#junit/4.13": {
+   "jar": "sha256-S4Uy9jvcDgZhUH+UfrMkqVTR26xjGtGciqmgD+7R2GM=",
+   "pom": "sha256-mg3Ew/orCG5wgiZzfvS7N4R8PLHOTiA1F8CfYwWyJn4="
+  },
+  "net/minidev#accessors-smart/2.4.9": {
+   "jar": "sha256-rM3Vx6xMSbFViQquof/KKpzNWCa1Yt2VqZ/BiHAD4DE=",
+   "pom": "sha256-/sBelw8jmtqEcfTqPwYRwDb7zHxD886qnl575vMhe7E="
+  },
+  "net/minidev#json-smart/2.4.10": {
+   "jar": "sha256-cMq16UiGMNxjGx/G5/pVDZXN3Rm6FNs5zsp8q/vU5a4=",
+   "pom": "sha256-qVnWK1dC8NmRu3zF15fvmHgT6U3pORcAzw2N9v0hOSs="
+  },
+  "net/sf/saxon#Saxon-HE/12.5": {
+   "jar": "sha256-mMOpHm5ar5s+KzdgHgSyFKbmcJhJPN2CMvy3Bf3ctnQ=",
+   "pom": "sha256-4POoVR24i2V+eFZjW3FOtjBFZAXusrFheQ6yjxh2mtc="
+  },
+  "nu/validator#galimatias/0.1.3": {
+   "jar": "sha256-s3y8RRNYTtaqHY91KevnervijB9U7GOw/yigCi2dKpo=",
+   "pom": "sha256-0pTwlIXl8ZksreBRvbe+5wkiW5sKPOPQkAn36KjwG10="
+  },
+  "org/apache#apache/23": {
+   "pom": "sha256-vBBiTgYj82V3+sVjnKKTbTJA7RUvttjVM6tNJwVDSRw="
+  },
+  "org/apache#apache/4": {
+   "pom": "sha256-npMjomuo6yOU7+8MltMbcN9XCAhjDcFHyrHnNUHMUZQ="
+  },
+  "org/apache/commons#commons-compress/1.21": {
+   "jar": "sha256-auz9VFlyillWAc+gcljRMZcv/Dm0kutIvdWWV3ovJEo=",
+   "pom": "sha256-Z1uwI8m+7d4yMpSZebl0Kl/qlGKApVobRi1Mp4AQiM0="
+  },
+  "org/apache/commons#commons-parent/52": {
+   "pom": "sha256-ddvo806Y5MP/QtquSi+etMvNO18QR9VEYKzpBtu0UC4="
+  },
+  "org/checkerframework#checker-qual/3.12.0": {
+   "jar": "sha256-/xB4WsKjV+xd6cKTy5gqLLtgXAMJ6kzBy5ubxtvn88s=",
+   "module": "sha256-0EeUnBuBCRwsORN3H6wvMqL6VJuj1dVIzIwLbfpJN3c=",
+   "pom": "sha256-d1t6425iggs7htwao5rzfArEuF/0j3/khakionkPRrk="
+  },
+  "org/codehaus/jackson#jackson-core-asl/1.9.12": {
+   "jar": "sha256-6x/Lo1VMhAj6QNF/tdCFzhUC2ZDAiUB2bpDRiAGtnDo=",
+   "pom": "sha256-zMvBzxyLTKh77gBCQ6rNqSHbTIKZU8j8xYgdJ5Q6s08="
+  },
+  "org/codehaus/jackson#jackson-mapper-asl/1.9.12": {
+   "jar": "sha256-Gm1lNR19dkVxk5HpM2vS+Slgc7COrAgpNdmxZQ2jUb4=",
+   "pom": "sha256-oLSWdmTSmzE/TGZWofZq5FVUO+lvfihI4UAhP/mT61A="
+  },
+  "org/docbook#schemas-docbook/5.2": {
+   "jar": "sha256-XtWJjTwyFiFGBa20hBJMwvHFtLnTBAvLoj1lG5wjYyc=",
+   "pom": "sha256-/5iFaXyLsF0VMw7MlViJRmhFRdJCHa979MRpfGBJ7Lk="
+  },
+  "org/docbook#schemas-publishers/5.2": {
+   "jar": "sha256-3nJLgZPe5Mrnenoq0QqzoJdbPspaSDiS2G5dfKDOslE=",
+   "pom": "sha256-hi8V19OqaFYbsHMSx50piQP6vPXmVMhT4NoRM4oGRxk="
+  },
+  "org/hamcrest#hamcrest-core/1.3": {
+   "jar": "sha256-Zv3vkelzk0jfeglqo4SlaF9Oh1WEzOiThqekclHE2Ok=",
+   "pom": "sha256-/eOGp5BRc6GxA95quCBydYS1DQ4yKC4nl3h8IKZP+pM="
+  },
+  "org/hamcrest#hamcrest-parent/1.3": {
+   "pom": "sha256-bVNflO+2Y722gsnyelAzU5RogAlkK6epZ3UEvBvkEps="
+  },
+  "org/hamcrest#hamcrest/2.2": {
+   "jar": "sha256-XmKEaonwXNeM2cGlU/NA0AJFg4DDIEVd0fj8VJeoocE=",
+   "pom": "sha256-s2E3N2xLP8923DN+KhvFtpGirBqpZqtdJiCak4EvpX0="
+  },
+  "org/ow2#ow2/1.5": {
+   "pom": "sha256-D4obEW52C4/mOJxRuE5LB6cPwRCC1Pk25FO1g91QtDs="
+  },
+  "org/ow2/asm#asm/9.3": {
+   "jar": "sha256-EmM2m1ninJQ5GN4R1tYVLi7GCFzmPlcQUW+MZ9No5Lw=",
+   "pom": "sha256-jqwH4p+K6oOoFW17Kfo2j26/O+z7IJyaGsNqvZBhI+A="
+  },
+  "org/relaxng#jing/20220510": {
+   "jar": "sha256-pg64pW1SO84I0HsIIp3em6sfawe0ueqoU8b+hJCnbYw=",
+   "pom": "sha256-hh2jb++pGVcI2lgGvSchsp4MZrV4hfj/Y7IT8DbegOI="
+  },
+  "org/relaxng#trang/20220510": {
+   "jar": "sha256-YqdKxJ+KnivZ2tqZcB9P4/KKSRgq22dmSZg1TQ6V3ZA=",
+   "pom": "sha256-HEnpvoDOLmZofConxov/MeEq7Kj/DvzVpm0IrCCeu94="
+  },
+  "org/slf4j#slf4j-api/1.7.36": {
+   "jar": "sha256-0+9XXj5JeWeNwBvx3M5RAhSTtNEft/G+itmCh3wWocA=",
+   "pom": "sha256-+wRqnCKUN5KLsRwtJ8i113PriiXmDL0lPZhSEN7cJoQ="
+  },
+  "org/slf4j#slf4j-nop/1.7.36": {
+   "jar": "sha256-whSViweBbLRBKzDHvb1DCP/ca6KoN2e486kinL2SdNY=",
+   "pom": "sha256-IKD3wGACDXX+9EcK5pSGYdQY69XqRUnGir7fIO6Gy2U="
+  },
+  "org/slf4j#slf4j-parent/1.7.36": {
+   "pom": "sha256-uziNN/vN083mTDzt4hg4aTIY3EUfBAQMXfNgp47X6BI="
+  },
+  "org/sonatype/oss#oss-parent/7": {
+   "pom": "sha256-tR+IZ8kranIkmVV/w6H96ne9+e9XRyL+kM5DailVlFQ="
+  },
+  "org/sonatype/oss#oss-parent/9": {
+   "pom": "sha256-+0AmX5glSCEv+C42LllzKyGH7G8NgBgohcFO8fmCgno="
+  },
+  "org/w3c#epubcheck/5.0.1": {
+   "jar": "sha256-SVZNDUq8FHn7NL5jcd4ZcVXdmt6aHixgCRw5EFtjY6M=",
+   "pom": "sha256-7Jbpc77m+vUrfxOMUrmiokd7NzhfrK30DCU8l8+Me5M="
+  },
+  "org/w3c/css#sac/1.3": {
+   "jar": "sha256-ADeFZp+SGq/k8TdGjdIKAaNhEelP10SfJsFueSTYLSM=",
+   "pom": "sha256-BGVcSAVWfExu9arkSR20MQ4q4zR3hP8XiI1F2L22aRk="
+  },
+  "org/xmlresolver#xmlresolver/6.0.9": {
+   "jar": "sha256-/EFFgL0ZLlkTcxlYOs2IjD565UKHlV5BBYLwJesCe+s=",
+   "module": "sha256-B9oZpOsprLNI02G7K67Mj7PC/gPoDYPXJ2SNmrvL+v0=",
+   "pom": "sha256-7SlDInPiwF/QJi5ojrrK2nc74QtH5tG7qV0E4osG2sE="
+  },
+  "org/xmlresolver#xmlresolver/6.0.9/data": {
+   "jar": "sha256-rrFsBvssluHmU+FkQtEF2N7lKbIos8OTcEzpKZ+SnCM="
+  },
+  "xerces#xercesImpl/2.9.1": {
+   "jar": "sha256-auVAp8hcgUrGS+pIAWs6b0XJXUdl9Uf8wAU9w2yU7Vw=",
+   "pom": "sha256-JGkAdY2p2Jst2FdWn8OceDGDBIFmgdyoK4S54m9Azkc="
+  }
+ }
+}
diff --git a/pkgs/by-name/do/docbook-xsltng/manifest.json b/pkgs/by-name/do/docbook-xsltng/manifest.json
new file mode 100644
index 000000000000..1e859c40801e
--- /dev/null
+++ b/pkgs/by-name/do/docbook-xsltng/manifest.json
@@ -0,0 +1,14 @@
+{
+  "version": "2.5.0",
+  "hash": "sha256-N63q0ZATIGti5JSzvlSAS0Y0vvG8Y3xOAA0N/5sLRd0=",
+  "dependencies": {
+    "xspec": {
+      "version": "2.2.4",
+      "hash": "sha256-cn6e9JdY9y/f6euL/6fdGJN0m4umuio/GecztDyUgD4="
+    },
+    "xsltExplorer": {
+      "version": "0.1.10",
+      "hash": "sha256-JJQUjRnuRsId7g30jg9Ivgy2Qk0vRnABkCnKUE2fqnY="
+    }
+  }
+}
diff --git a/pkgs/by-name/do/docbook-xsltng/package.nix b/pkgs/by-name/do/docbook-xsltng/package.nix
new file mode 100644
index 000000000000..4431486d81f4
--- /dev/null
+++ b/pkgs/by-name/do/docbook-xsltng/package.nix
@@ -0,0 +1,160 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  fetchurl,
+  gradle,
+  dart-sass,
+  makeWrapper,
+  jre,
+  python3,
+}:
+
+let
+  manifest = lib.trivial.importJSON ./manifest.json;
+  # not fetchFromGitHub, because it uses fetchzip, which would extract the files automatically, which is not expected.
+  xspec =
+    with manifest.dependencies.xspec;
+    fetchurl {
+      url = "https://github.com/xspec/xspec/archive/v${version}.zip";
+      hash = hash;
+    };
+  xsltExplorer =
+    with manifest.dependencies.xsltExplorer;
+    fetchurl {
+      url = "https://github.com/ndw/xsltexplorer/releases/download/${version}/xsltexplorer-${version}.zip";
+      hash = hash;
+    };
+in
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "docbook-xsltng";
+  inherit (manifest) version;
+
+  src = fetchFromGitHub {
+    owner = "docbook";
+    repo = "xslTNG";
+    rev = finalAttrs.version;
+    inherit (manifest) hash;
+  };
+
+  # These are all for the check phase.
+  postPatch = ''
+    patchShebangs --build src/test/resources/xspec/xspec.sh
+
+    substituteInPlace build.gradle \
+        --replace-fail 'https://github.com/xspec/xspec/archive/v''${xspecVersion}.zip' \
+            file://${xspec} \
+        --replace-fail 'https://github.com/ndw/xsltexplorer/releases/download/''${xsltExplorerVersion}/xsltexplorer-''${xsltExplorerVersion}.zip' \
+            file://${xsltExplorer}
+
+    substituteInPlace src/bin/docbook.py \
+        --replace-fail 'str(Path.home())' \
+            \"$PWD/nix-temp/home\"
+  '';
+
+  nativeBuildInputs =
+    [
+      gradle
+      dart-sass
+      makeWrapper
+      python3
+    ]
+    ++ (with python3.pkgs; [
+      pygments
+      click
+    ]);
+
+  mitmCache = gradle.fetchDeps {
+    inherit (finalAttrs) pname;
+    data = ./deps.json;
+  };
+
+  __darwinAllowLocalNetworking = true;
+
+  gradleFlags = map (propDef: "-P" + propDef) [
+    "requireCompileSuccess=true"
+    "requireTestSuccess=true"
+    /*
+      Although we should keep the versions of dependencies consistent with the upstream,
+      coercing the build system to follow ours does no harm and provides extra robustness.
+    */
+    "xspecVersion=${manifest.dependencies.xspec.version}"
+    "xsltExplorerVersion=${manifest.dependencies.xsltExplorer.version}"
+  ];
+
+  gradleBuildTask = [
+    "makeXslt"
+    "jar"
+    "guide"
+  ];
+
+  doCheck = true;
+
+  nativeCheckInputs =
+    [ jre ]
+    ++ (with python3.pkgs; [
+      cython
+      # saxonche # FIXME: Not available in Nixpkgs.
+      lxml
+      html5-parser
+    ]);
+
+  preCheck = ''
+    mkdir -p nix-temp/home
+  '';
+
+  gradleCheckTask = [ "test" ];
+
+  /*
+    The executable uses the same name as the upstream Python script, since
+    > This script behaves much like the JAR file described in Section 2.1, “Using the Jar”.
+    > In particular, it accepts the same command line options as Saxon, with the same caveats.
+  */
+  installPhase = ''
+    runHook preInstall
+
+    dst_xslt=$out/share/xml/docbook-xslTNG
+    dst_jar=$out/share/docbook-xslTNG
+    dst_bin=$out/bin
+    dst_doc=$out/share/doc/docbook-xslTNG
+    mkdir -p $dst_xslt $dst_jar $dst_bin $dst_doc
+
+    cp -pr -t $dst_xslt build/xslt/*
+    cp -pr -t $dst_jar build/libs/*
+    makeWrapper ${jre}/bin/java $dst_bin/docbook \
+        --add-flags "-jar $dst_jar/docbook-xslTNG-${finalAttrs.version}.jar"
+    cp -pr -t $dst_doc build/guide/*
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = {
+    command = ./update.py;
+    supportedFeatures = [ "commit" ];
+  };
+
+  meta = {
+    description = "Next Generation of DocBook stylesheets in XSLT";
+    longDescription = ''
+      These are XSLT 3.0 stylesheets for DocBook. They transform DocBook XML
+      documents into clean, semantically rich HTML5. A CSS stylesheet suitable
+      for online presentation is included. Producing high quality print output
+      with a paged media capable CSS processor is also supported.
+
+      The resources referred to by the generated HTML files can be find in
+      [the DocBook CDN](https://cdn.docbook.org/release/xsltng/${finalAttrs.version}/resources/).
+      You can make the files point to them by changing the parameter
+      `$resource-base-uri`.
+    '';
+    homepage = "https://xsltng.docbook.org/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ rc-zb ];
+    mainProgram = "docbook";
+    platforms = lib.platforms.unix;
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryBytecode
+    ];
+  };
+})
diff --git a/pkgs/by-name/do/docbook-xsltng/update.py b/pkgs/by-name/do/docbook-xsltng/update.py
new file mode 100755
index 000000000000..285f2609b486
--- /dev/null
+++ b/pkgs/by-name/do/docbook-xsltng/update.py
@@ -0,0 +1,128 @@
+#! /usr/bin/env nix-shell
+#! nix-shell -p python3 -i python3
+
+import os
+import subprocess
+import json
+import urllib.request as ureq
+
+MANIFEST_FILENAME = "manifest.json"
+RELEASE_INFO_URL = "https://api.github.com/repos/docbook/xslTNG/releases/latest"
+ARCHIVE_URL_TEMPLATE = "https://github.com/docbook/xslTNG/archive/refs/tags/{}.zip"
+GRADLE_PROPERTIES_URL_TEMPLATE = (
+    "https://github.com/docbook/xslTNG/raw/refs/tags/{}/gradle.properties"
+)
+XSPEC_URL_TEMPLATE = "https://github.com/xspec/xspec/archive/v{}.zip"
+XSLT_EXPLORER_URL_TEMPLATE = (
+    "https://github.com/ndw/xsltexplorer/releases/download/{0}/xsltexplorer-{0}.zip"
+)
+
+
+def gethash(url, unpack=False):
+    sha256 = subprocess.run(
+        ["nix-prefetch-url", url] + (["--unpack"] if unpack else []),
+        check=True,
+        capture_output=True,
+        encoding="utf-8",
+    ).stdout.strip()
+    sri = subprocess.run(
+        ["nix-hash", "--to-sri", "--type", "sha256", sha256],
+        check=True,
+        capture_output=True,
+        encoding="utf-8",
+    ).stdout.strip()
+    return sri
+
+
+def fetchjson(url):
+    with ureq.urlopen(url) as r:
+        return json.loads(r.read())
+
+
+def storejson(path, obj):
+    with open(path, "w", encoding="utf-8") as f:
+        json.dump(obj, f, indent=2)
+        f.write("\n")
+
+
+def findnixroot(startpoint=os.path.dirname(os.path.abspath(__file__))):
+    check_dir = startpoint
+    while True:
+        rootlike = os.path.join(check_dir, "default.nix")
+        if os.path.isfile(rootlike):
+            return rootlike
+        elif os.path.dirname(check_dir) == check_dir:
+            raise Exception("fail to find the root directory of the Nix workspace")
+        else:
+            check_dir = os.path.dirname(check_dir)
+
+
+os.chdir(os.path.dirname(os.path.abspath(__file__)))
+
+tag_name = fetchjson(RELEASE_INFO_URL)["tag_name"]
+with open(MANIFEST_FILENAME, "r") as f:
+    former_tag_name = json.load(f)["version"]
+if tag_name == former_tag_name:
+    raise Exception("no newer version available")
+
+xspec_version = None
+xslt_explorer_version = None
+for row in ureq.urlopen(GRADLE_PROPERTIES_URL_TEMPLATE.format(tag_name)):
+    try:
+        key, value = row.decode("utf-8").strip().split("=", maxsplit=1)
+        if key == "xspecVersion":
+            xspec_version = value
+        elif key == "xsltExplorerVersion":
+            xslt_explorer_version = value
+    except ValueError:
+        pass
+
+hash = gethash(ARCHIVE_URL_TEMPLATE.format(tag_name), unpack=True)
+xspec_hash = gethash(XSPEC_URL_TEMPLATE.format(xspec_version))
+xslt_explorer_hash = gethash(XSLT_EXPLORER_URL_TEMPLATE.format(xslt_explorer_version))
+
+storejson(
+    MANIFEST_FILENAME,
+    {
+        "version": tag_name,
+        "hash": hash,
+        "dependencies": {
+            "xspec": {
+                "version": xspec_version,
+                "hash": xspec_hash,
+            },
+            "xsltExplorer": {
+                "version": xslt_explorer_version,
+                "hash": xslt_explorer_hash,
+            },
+        },
+    },
+)
+
+mitm_cache_updater_path = subprocess.run(
+    [
+        "nix-build",
+        findnixroot(),
+        "-A",
+        os.environ["UPDATE_NIX_ATTR_PATH"] + ".mitmCache.updateScript",
+        "--no-out-link",
+    ],
+    check=True,
+    capture_output=True,
+    encoding="utf-8",
+).stdout.strip()
+
+subprocess.run([mitm_cache_updater_path], check=True)
+
+print(
+    json.dumps(
+        [
+            {
+                "attrPath": os.environ["UPDATE_NIX_ATTR_PATH"],
+                "oldVersion": former_tag_name,
+                "newVersion": tag_name,
+            },
+        ],
+        indent=2,
+    )
+)
