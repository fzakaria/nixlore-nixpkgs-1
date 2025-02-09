From: "Thomas Sanchez" <me@thomas-sanchez.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] stirling-pdf: 0.43.1 -> 0.45.0
Date: Sun, 09 Feb 2025 15:37:02 +0000
Message-ID: <380655.patch.b86cf384f6a5@nixpkgs.nixlore.dev>
In-Reply-To: <380655@nixpkgs.nixlore.dev>
References: <380655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380655/commits/b86cf384f6a5f0c6af27d1e1f7fbd51606e36f71
X-GitHub-Login: daedric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stirling-pdf/deps.json   | 1031 ++++++++++++----------
 pkgs/by-name/st/stirling-pdf/package.nix |    4 +-
 2 files changed, 544 insertions(+), 491 deletions(-)

diff --git a/pkgs/by-name/st/stirling-pdf/deps.json b/pkgs/by-name/st/stirling-pdf/deps.json
index f588eb8ea461..f23fb76600b0 100644
--- a/pkgs/by-name/st/stirling-pdf/deps.json
+++ b/pkgs/by-name/st/stirling-pdf/deps.json
@@ -109,37 +109,37 @@
   "com/fasterxml#oss-parent/61": {
    "pom": "sha256-NklRPPWX6RhtoIVZhqjFQ+Er29gF7e75wSTbVt0DZUQ="
   },
-  "com/fasterxml/jackson#jackson-base/2.18.2": {
-   "pom": "sha256-71dLcvW0iUgET2g3a4dMiK4JoCncjgX2Shwwvftt4Uo="
+  "com/fasterxml/jackson#jackson-base/2.18.3": {
+   "pom": "sha256-1bv9PIRFIw5Ji2CS3oCa/WXPUE0BOTLat7Pf1unzpP0="
   },
-  "com/fasterxml/jackson#jackson-bom/2.18.2": {
-   "pom": "sha256-UkfNwwFyXT9n9+8EkDconVr3CdaXK89LFwluRUjSlWs="
+  "com/fasterxml/jackson#jackson-bom/2.18.3": {
+   "pom": "sha256-8dTGrrMhGGUMgF/pu8XulA+o8s19DwT6Q2BVHponspA="
   },
   "com/fasterxml/jackson#jackson-parent/2.18.1": {
    "pom": "sha256-0IIvrBoCJoRLitRFySDEmk9hkWnQmxAQp9/u0ZkQmYw="
   },
-  "com/fasterxml/jackson/core#jackson-annotations/2.18.2": {
-   "jar": "sha256-WBvWEADvdkiUP3gcoFaJ5W0D9gUnSDZajis6m10/oy8=",
-   "module": "sha256-4Ruvm1NubflNqmNaEBPsPgabhmuOES3cKqBEahVQUNw=",
-   "pom": "sha256-CyvWlOqJJn7qSBJqilskplI0xkM4dULSRGnRlb+6HPg="
+  "com/fasterxml/jackson/core#jackson-annotations/2.18.3": {
+   "jar": "sha256-iqV0DYC1pQJVCLQbutuqH7N3ImfGKLLjBoGk9F+LiTE=",
+   "module": "sha256-RkWF2yH0irFZ6O9XnNfo5tMHoEdhGZZRw+zBf05ydF0=",
+   "pom": "sha256-ucmLqeKephtpPUyMgBlo/qriILKyACNkp7zsUkmYOEs="
   },
-  "com/fasterxml/jackson/core#jackson-core/2.18.2": {
-   "jar": "sha256-2AVK58DRwtL1XSjkYCbr5YkogfP6tfQ5IzGEOBw7Sh8=",
-   "module": "sha256-ynjGBDZ2f8w2zhRrd05PUKnLn2MtExcsRLrojgwDz6I=",
-   "pom": "sha256-4GWwA50h9N/ORr1DEEx9dtWFa9cy4qqGDMWkonDtct4="
+  "com/fasterxml/jackson/core#jackson-core/2.18.3": {
+   "jar": "sha256-BWvE0+XlPOghRQ+pez+eD43eElz22miENTux8JWC4dk=",
+   "module": "sha256-mDbVp/Iba8VNfybeh8izBd3g5PGEsqyJUOmhsd9Hw0A=",
+   "pom": "sha256-N9xrj2ORpHCawhXKmPojQcbdZWE8InfZak/YKi9Q48k="
   },
-  "com/fasterxml/jackson/core#jackson-databind/2.18.2": {
-   "jar": "sha256-SzZOaFDciRcvzx1N0muP9UiO2kT/RlfiLdJlID3Vqzw=",
-   "module": "sha256-jH2sL3J4GNiEeoKqTqxrAXTXnPBN+Q3iJGBy5t005wA=",
-   "pom": "sha256-STo9tkR7eo7Ls3JCNMbOZ31y20sE9roAjw6+rqe+Wp0="
+  "com/fasterxml/jackson/core#jackson-databind/2.18.3": {
+   "jar": "sha256-UQvdp1p6YYbFvzO4USOUiKFFCQauV1cSHy4cxIp+EI8=",
+   "module": "sha256-ZCqggPhbIAV3ifrPKsaibhR4NbUDPidSDstpe8RD/Lo=",
+   "pom": "sha256-5Y9IrBTk29SFldaeILrTUBnsEoFRTvfvFV4YByraYX8="
   },
-  "com/fasterxml/jackson/module#jackson-module-parameter-names/2.18.2": {
-   "jar": "sha256-Z6aktrkfPUUN8h53QX9AC+Zjvgz1KOSDSczDgc90s7A=",
-   "module": "sha256-LBXqycqNl7Q4LNOEMlHIrH7uIlbPfcPknsydE2t2z04=",
-   "pom": "sha256-IBZ1+nWRQy+yYIuQ0hgiPncyqU0BNG/ip1/GqbrLRNE="
+  "com/fasterxml/jackson/module#jackson-module-parameter-names/2.18.3": {
+   "jar": "sha256-N5ckHimfzem+K/XzpSrGG2b3SecVdHj1skbrWX6WLCY=",
+   "module": "sha256-kRB76S9bch8VtwCtgfr9E+vfI2dRqSYHzldYuHXKwdo=",
+   "pom": "sha256-T6a2oB7BPGZAXWNIa6nurP/SS9xwUpeO4Im5YOSkI+Q="
   },
-  "com/fasterxml/jackson/module#jackson-modules-java8/2.18.2": {
-   "pom": "sha256-s6z7kQ0CPpOkGZr8zeH/nsX6sMVQ3E+WilBXEXrLCzY="
+  "com/fasterxml/jackson/module#jackson-modules-java8/2.18.3": {
+   "pom": "sha256-rehezbxjw22XyQcnNfQfeUGO+K0EA755gtr/9BxfruM="
   },
   "com/github/jk1#gradle-license-report/2.9": {
    "jar": "sha256-6/1tqFFlTFMhbuqe2hSFwS4M1t5amRm/XalzWgIfMq8=",
@@ -520,41 +520,41 @@
   "org/sonatype/oss#oss-parent/9": {
    "pom": "sha256-+0AmX5glSCEv+C42LllzKyGH7G8NgBgohcFO8fmCgno="
   },
-  "org/springdoc#springdoc-openapi-gradle-plugin/1.8.0": {
-   "jar": "sha256-lAdaoBdXoMHVc63pFFwJiWPwhP7v0x3JXWVgbFA1hfQ=",
-   "module": "sha256-by2CiAeWEWkpP09biX98PudtoG3Gu52UrLPV8kGOmYw=",
-   "pom": "sha256-4CMQC3oczVQmo9cPklZdW8Xdf/51f6TqYGOhkpBlCHM="
+  "org/springdoc#springdoc-openapi-gradle-plugin/1.9.0": {
+   "jar": "sha256-T+RZKiwmtTiSrLep0TSKnamOcnMp8vJRpfhvvVucH64=",
+   "module": "sha256-aJPg4AegxTFzaVUdt5lZYgr2Mx2k2S0DogS5X+00FNY=",
+   "pom": "sha256-B8u4VtyB/FGqakUr7VIKyw722mvJrUvO7+JSM/u6ml0="
   },
-  "org/springdoc/openapi-gradle-plugin#org.springdoc.openapi-gradle-plugin.gradle.plugin/1.8.0": {
-   "pom": "sha256-LRFzQyMeKb4i5Im8H0gl4dS771RZBeeTJE6VIhlXFU8="
+  "org/springdoc/openapi-gradle-plugin#org.springdoc.openapi-gradle-plugin.gradle.plugin/1.9.0": {
+   "pom": "sha256-tl5WbBE1MB1a3ZBIt2+eSkYygpKKJ27CMFDL64QIWd0="
   },
-  "org/springframework#spring-core/6.2.3": {
-   "jar": "sha256-SVMWhN8jBPDmEfd1+rp5Jzx3UE632FZZLYMOI4np6xQ=",
-   "module": "sha256-qn+EiEW+ahEMm9rPFRSfnp4wTaRS/oHqEbcb0uQbxtk=",
-   "pom": "sha256-iiURsdM4PfstvI0mmPlzR4LvZ8wg4e26hKEYrRFERvI="
+  "org/springframework#spring-core/6.2.5": {
+   "jar": "sha256-TO4Czy0CJ8Hxv7l8Ltwp06+DuTyD0Is45Zh8P6D+Tx4=",
+   "module": "sha256-L8IU0itA9AB9/adE+FHn755yjRgoYFfw9ZTrlUvIriA=",
+   "pom": "sha256-K2lVoWZQfbOAVQK84ifbJ4+s37ynyqM6cThHhw4B8oI="
   },
-  "org/springframework#spring-jcl/6.2.3": {
-   "jar": "sha256-jGXsXtZIlmpHDmtIsny+v18fQSvUayQ+ARHF1dlu/oY=",
-   "module": "sha256-PxqK+qC2Yi3g2S/4zTFpBoB1CGXpSJSu7DCf7kmqDEs=",
-   "pom": "sha256-BSEm2SxKXGAHZjYcxATm4AR7V6VjfQKI0CTvb5IAPn8="
+  "org/springframework#spring-jcl/6.2.5": {
+   "jar": "sha256-T5ORX6sQwU3zuQBUz9XRwBop3vWbbiXA8z2erE/+wHk=",
+   "module": "sha256-XmoAS9bTzk9i7in2ByXOmGmn9q3uqHiA6oGj/CPCPRI=",
+   "pom": "sha256-8t98qvowo7Ku34ViqGh0RsJUMviNNvGwt3+keA7nxr0="
   },
-  "org/springframework/boot#org.springframework.boot.gradle.plugin/3.4.3": {
-   "pom": "sha256-TBxFUSwamoj+TrMITcNZuUmtJWM5qmydh1W3fVzLUS8="
+  "org/springframework/boot#org.springframework.boot.gradle.plugin/3.4.4": {
+   "pom": "sha256-Hf1lJt1GlYHQ1jrd1225jKD1knmiINxApZsRvNHJEkM="
   },
-  "org/springframework/boot#spring-boot-buildpack-platform/3.4.3": {
-   "jar": "sha256-9Fz2SHx7VThwClT26KIcvwQ9MJM09qDM1K3wGPAO3w8=",
-   "module": "sha256-uMfbOuB5Z4htPZjwFygahjwCV8jhdzxAGR8TQyQm598=",
-   "pom": "sha256-pW0pQxL9lL4GQixjMoczP5ZCxiIrxPJXqL07ptBW+jU="
+  "org/springframework/boot#spring-boot-buildpack-platform/3.4.4": {
+   "jar": "sha256-lmDNqob4rSIKcIJFcjsOKGBQyITOKv9hhdpFOUZZw/w=",
+   "module": "sha256-JyTPS5Ubyju6vPNNHeh+U1U866OasPJ42TVbZ/wah8g=",
+   "pom": "sha256-1ezt4zuJ/xGImOuYeR5a86QUwvJKJOKAR7bgKrC55RM="
   },
-  "org/springframework/boot#spring-boot-gradle-plugin/3.4.3": {
-   "jar": "sha256-L/upm2ru6tgT7U6iHt/S49n1C2d7b5PxixHqUnzv0Cw=",
-   "module": "sha256-11HDMtbZ129uiJyTON/Wi3s1XA+hDsbDVjY8yyil/LM=",
-   "pom": "sha256-+FLbfAT1AmxT3gkQRMRzLvZUbbxZa+kRzBuPViMjhWw="
+  "org/springframework/boot#spring-boot-gradle-plugin/3.4.4": {
+   "jar": "sha256-aHbhy0xWekvrAtGDH6rxe0G4gfX2acarshLU1VHGOCQ=",
+   "module": "sha256-G4T/5dOIbasfYuJmtHF5PNhlxLYOpDUuJlMD+qtCoq4=",
+   "pom": "sha256-dqoxfADGPFeHN7oKh/kE7Dsc89RTCRaRVd7okJYI/1w="
   },
-  "org/springframework/boot#spring-boot-loader-tools/3.4.3": {
-   "jar": "sha256-RqvmIrmVLdyuyOCf2eQINZM4l+y2fSlDDSNYaFpQ1p0=",
-   "module": "sha256-s9b/bSe/6RbZu0yl4qclapOc443AmcVcDbd/IzJfIMc=",
-   "pom": "sha256-D3SaPL0ST/V7o0/KlCaemtfs8oybxcOvlR8s8BUnlO8="
+  "org/springframework/boot#spring-boot-loader-tools/3.4.4": {
+   "jar": "sha256-Ww0fHB1gD3AMbSC3TAT26CWz8Wbd0huV0ZMMBN+a9fc=",
+   "module": "sha256-q0vSs/CphMZBlCmxK18WzgmkASjM7omFWWf8VriUKso=",
+   "pom": "sha256-t1a6bsjKt7SaRvCPn13Htd7hIEmKyM0TATdF0poG2XI="
   },
   "org/tomlj#tomlj/1.0.0": {
    "jar": "sha256-Mml8dWeykhxHNnioILE/xkcAqoe7FFdu60jQ7VhHz9Q=",
@@ -570,16 +570,16 @@
   }
  },
  "https://repo.maven.apache.org/maven2": {
-  "ch/qos/logback#logback-classic/1.5.16": {
-   "jar": "sha256-+YWjOmjZALrexbDDxhOrnbZkFdLPN4mHNX3tnaU3DjI=",
-   "pom": "sha256-y7yWslAAjVh6BnN3xzawF6fBqCxSgGh8KpCGDB4uuYc="
+  "ch/qos/logback#logback-classic/1.5.18": {
+   "jar": "sha256-PhUz0DIfiBXu9GdQruARG0FVT5pGRMPE0tQEdEsJ9g8=",
+   "pom": "sha256-1VfNKrI95KR+zocGQhYqn5Rzn80LHDE+J4MlFO4gODM="
   },
-  "ch/qos/logback#logback-core/1.5.16": {
-   "jar": "sha256-8V4ga5jKJSlFBtLa3+XOKm2p35z3yF2OcZH5mkIt88k=",
-   "pom": "sha256-Z6n5D3mGkdzVd2xRk6b/QSa6lFsDRiv67dZXoUZ2IZU="
+  "ch/qos/logback#logback-core/1.5.18": {
+   "jar": "sha256-hROee1e0ZPjl42Mm3YExdki+0ZnMxPmM1CWF+NdXECc=",
+   "pom": "sha256-x3JHKX1dm7ngTpLUyC51xujqviRUNokvkRQzW4t5DIM="
   },
-  "ch/qos/logback#logback-parent/1.5.16": {
-   "pom": "sha256-PrpFA3BWtKOwfxEwviXXpd1NRpH+uTlGbzFs7PlmTmg="
+  "ch/qos/logback#logback-parent/1.5.18": {
+   "pom": "sha256-U8PiGxI7vTijAbQNDYFAlOrUehAj0h1hPMdI1w57nGk="
   },
   "com/adobe/xmp#xmpcore/6.1.11": {
    "jar": "sha256-j3AzxXm5n6DZ1t3LlEiHW15LV3w1AAInjORpl9Z4tzc=",
@@ -616,8 +616,8 @@
   "com/fasterxml#oss-parent/61": {
    "pom": "sha256-NklRPPWX6RhtoIVZhqjFQ+Er29gF7e75wSTbVt0DZUQ="
   },
-  "com/fasterxml/jackson#jackson-base/2.18.2": {
-   "pom": "sha256-71dLcvW0iUgET2g3a4dMiK4JoCncjgX2Shwwvftt4Uo="
+  "com/fasterxml/jackson#jackson-base/2.18.3": {
+   "pom": "sha256-1bv9PIRFIw5Ji2CS3oCa/WXPUE0BOTLat7Pf1unzpP0="
   },
   "com/fasterxml/jackson#jackson-bom/2.15.2": {
    "pom": "sha256-Hq1jAlXEiMUbXgq1YMdsI3GtJq422t8JKcUmVy6ls4s="
@@ -631,6 +631,9 @@
   "com/fasterxml/jackson#jackson-bom/2.18.2": {
    "pom": "sha256-UkfNwwFyXT9n9+8EkDconVr3CdaXK89LFwluRUjSlWs="
   },
+  "com/fasterxml/jackson#jackson-bom/2.18.3": {
+   "pom": "sha256-8dTGrrMhGGUMgF/pu8XulA+o8s19DwT6Q2BVHponspA="
+  },
   "com/fasterxml/jackson#jackson-parent/2.15": {
    "pom": "sha256-bN+XvGbzifY+NoUNL1UtEhZoj45aWHJ9P2qY7fhnXN4="
   },
@@ -640,67 +643,67 @@
   "com/fasterxml/jackson#jackson-parent/2.18.1": {
    "pom": "sha256-0IIvrBoCJoRLitRFySDEmk9hkWnQmxAQp9/u0ZkQmYw="
   },
-  "com/fasterxml/jackson/core#jackson-annotations/2.18.2": {
-   "jar": "sha256-WBvWEADvdkiUP3gcoFaJ5W0D9gUnSDZajis6m10/oy8=",
-   "module": "sha256-4Ruvm1NubflNqmNaEBPsPgabhmuOES3cKqBEahVQUNw=",
-   "pom": "sha256-CyvWlOqJJn7qSBJqilskplI0xkM4dULSRGnRlb+6HPg="
+  "com/fasterxml/jackson/core#jackson-annotations/2.18.3": {
+   "jar": "sha256-iqV0DYC1pQJVCLQbutuqH7N3ImfGKLLjBoGk9F+LiTE=",
+   "module": "sha256-RkWF2yH0irFZ6O9XnNfo5tMHoEdhGZZRw+zBf05ydF0=",
+   "pom": "sha256-ucmLqeKephtpPUyMgBlo/qriILKyACNkp7zsUkmYOEs="
   },
-  "com/fasterxml/jackson/core#jackson-core/2.18.2": {
-   "jar": "sha256-2AVK58DRwtL1XSjkYCbr5YkogfP6tfQ5IzGEOBw7Sh8=",
-   "module": "sha256-ynjGBDZ2f8w2zhRrd05PUKnLn2MtExcsRLrojgwDz6I=",
-   "pom": "sha256-4GWwA50h9N/ORr1DEEx9dtWFa9cy4qqGDMWkonDtct4="
+  "com/fasterxml/jackson/core#jackson-core/2.18.3": {
+   "jar": "sha256-BWvE0+XlPOghRQ+pez+eD43eElz22miENTux8JWC4dk=",
+   "module": "sha256-mDbVp/Iba8VNfybeh8izBd3g5PGEsqyJUOmhsd9Hw0A=",
+   "pom": "sha256-N9xrj2ORpHCawhXKmPojQcbdZWE8InfZak/YKi9Q48k="
   },
-  "com/fasterxml/jackson/core#jackson-databind/2.18.2": {
-   "jar": "sha256-SzZOaFDciRcvzx1N0muP9UiO2kT/RlfiLdJlID3Vqzw=",
-   "module": "sha256-jH2sL3J4GNiEeoKqTqxrAXTXnPBN+Q3iJGBy5t005wA=",
-   "pom": "sha256-STo9tkR7eo7Ls3JCNMbOZ31y20sE9roAjw6+rqe+Wp0="
+  "com/fasterxml/jackson/core#jackson-databind/2.18.3": {
+   "jar": "sha256-UQvdp1p6YYbFvzO4USOUiKFFCQauV1cSHy4cxIp+EI8=",
+   "module": "sha256-ZCqggPhbIAV3ifrPKsaibhR4NbUDPidSDstpe8RD/Lo=",
+   "pom": "sha256-5Y9IrBTk29SFldaeILrTUBnsEoFRTvfvFV4YByraYX8="
   },
-  "com/fasterxml/jackson/dataformat#jackson-dataformat-yaml/2.18.2": {
-   "jar": "sha256-OBocBxHku4hWGmwACLWpRUZWKMoHdkzNZqDZfuB61hI=",
-   "module": "sha256-evxmQXLDpubGw1hHZaAyncb+q7/mu6ibrq2L0un77Hs=",
-   "pom": "sha256-9W9UNh5DSV7TuiShoG8OO3QZA+Q+0TLxpq086QErhBU="
+  "com/fasterxml/jackson/dataformat#jackson-dataformat-yaml/2.18.3": {
+   "jar": "sha256-PKAOR8/LQ+eUON3PyPxzXp66w4JPt3aROGCb5r1W5IM=",
+   "module": "sha256-v2AjrStgVyCsbaJ6K16Y7bGjJs0L9jfDpAtiH+jgk80=",
+   "pom": "sha256-a056nStXQq6hOMFcDJ3gRjLxotjebnYe3vizYJK0hko="
   },
-  "com/fasterxml/jackson/dataformat#jackson-dataformats-text/2.18.2": {
-   "pom": "sha256-4h1diLBHShG3H+lBAMT1KVv6F08u5q5LCtArdhZHhkg="
+  "com/fasterxml/jackson/dataformat#jackson-dataformats-text/2.18.3": {
+   "pom": "sha256-VnParMboVZdt7O3rRtxjOVprGsmkg+Zy8IMc9G/gbiU="
   },
-  "com/fasterxml/jackson/datatype#jackson-datatype-jdk8/2.18.2": {
-   "jar": "sha256-8w139YJrnpgTNC6Eq0Egle1O1c9P72+TzruEjLD9ApQ=",
-   "module": "sha256-QRhvKEmAd1gdVKfhHydHr6u3vklp21tiwEsfuJs0sAA=",
-   "pom": "sha256-Zd4yKbqOtpnZSDT8dd3S7elk6Lp2y7F/VlU2YCcoIio="
+  "com/fasterxml/jackson/datatype#jackson-datatype-jdk8/2.18.3": {
+   "jar": "sha256-H1F6+RrOVBUFJc2zCgEvyhmlNhlFZHVvWAwhrPx+BKA=",
+   "module": "sha256-7QX+6N/FAwRMH4PwROBtcYwzYEK8FzqloevfdzQXyG8=",
+   "pom": "sha256-/14lbEPjXWUtZhVeVmqYYqWbuzCM3GNvSIi96PVq9Tw="
   },
-  "com/fasterxml/jackson/datatype#jackson-datatype-jsr310/2.18.2": {
-   "jar": "sha256-4tIC1GBuI66vilqWMtsG9f79W2PSUcP1A/n6qnhTDlw=",
-   "module": "sha256-Jd8o9WC1kI6hAYUATV/Bkyk0hHBj5mcpJID2dbOx7eQ=",
-   "pom": "sha256-FivnrZea9eDHOc1+0BiJ+Br0ggDJ+RJ5lqElrFGzSkc="
+  "com/fasterxml/jackson/datatype#jackson-datatype-jsr310/2.18.3": {
+   "jar": "sha256-Lh3y/rk2g9N5lpzq94t2oKwRXGfQRnGVj9307tbmQB0=",
+   "module": "sha256-Kt37kDio5g8OlWOZLC3sdYpQxDvH8ECVnYXbbp1o04w=",
+   "pom": "sha256-LIA9pFO2CM4OQ6FscvAaWf5Dg++oV6jxszQhc2bqJk0="
   },
-  "com/fasterxml/jackson/jaxrs#jackson-jaxrs-base/2.18.2": {
-   "jar": "sha256-Ir2kpF97vD3fBB1hX1H/rZw8/xwEb9cPgOsUT3vWlyI=",
-   "module": "sha256-gblJEkjbxaEkgxS+YQ6EPinyvhDRzb2oSVeG92NIJPc=",
-   "pom": "sha256-oF8ul4+JYiveopQitZ1kRrYk4jQOtFzoGws7MqaSiqc="
+  "com/fasterxml/jackson/jaxrs#jackson-jaxrs-base/2.18.3": {
+   "jar": "sha256-2IHLJn1S72vZMBlL6noZejGCS2y/n7kL0MVtOhQXqaQ=",
+   "module": "sha256-vDXtauZ38TSvDYNI+OE+3HsMZrzID9vtObw0Nty0NE0=",
+   "pom": "sha256-QkD9GCw9mhos/Dw1Sht4TP92UuDaEb7sRW/+8EHklUU="
   },
-  "com/fasterxml/jackson/jaxrs#jackson-jaxrs-json-provider/2.18.2": {
-   "jar": "sha256-43QlZIDa+3EHDcOFrnDjeCRwENsVTI8pMUHCiHRzT1U=",
-   "module": "sha256-G0+pJqx2NfoSPRypjBJNhiCbFwKk6xGVnqi7tHAxOEY=",
-   "pom": "sha256-N1b7GWMJDrmTKRBR98SS2WQnHosV+g58+0HgiJWGPew="
+  "com/fasterxml/jackson/jaxrs#jackson-jaxrs-json-provider/2.18.3": {
+   "jar": "sha256-+Y2q3WXsdFSzEKkGeROQAg4aCUiEOOvJya5RrB5MKlU=",
+   "module": "sha256-tOVZdY/GWJNlQgbTcfnDStm08pvI+wHNzYyJK4tC+Pw=",
+   "pom": "sha256-LS6MY3T8hjds8zZV5KLMQsDNO/2yE9MkkU82g2foL9Y="
   },
-  "com/fasterxml/jackson/jaxrs#jackson-jaxrs-providers/2.18.2": {
-   "pom": "sha256-NJBwwUCuHb7rwq/7yFGy6xViWVKjAwa/vVazE0aeXcg="
+  "com/fasterxml/jackson/jaxrs#jackson-jaxrs-providers/2.18.3": {
+   "pom": "sha256-B9ePaypXav7OC2De+BfH/sL9mv6JoWHRfGBeptYKuhw="
   },
-  "com/fasterxml/jackson/module#jackson-module-jaxb-annotations/2.18.2": {
-   "jar": "sha256-ZFyk3imYBHPxmubAjXws4OP9JzJE0xVbXao7yC+hPUE=",
-   "module": "sha256-wRlrUgwa7RJ88R3ka0l9gbxPNVquWqvIFwcwfX6x30U=",
-   "pom": "sha256-T2FGzIFi5nDA1ERI8q1Iqf9WSeQHFmhM+gSua2Bm+fA="
+  "com/fasterxml/jackson/module#jackson-module-jaxb-annotations/2.18.3": {
+   "jar": "sha256-aZymoQM6tTzXhQSndsPjX2sa9Bln5/w1C5wZ0L8m87A=",
+   "module": "sha256-576Qmss0xxLC6scGo8DIbc8GmlBA1UmMTHlrQ84zFBo=",
+   "pom": "sha256-J3x7fDLlnKF6STK3pk0xT7UE6zIskPoM2C3galzLhU4="
   },
-  "com/fasterxml/jackson/module#jackson-module-parameter-names/2.18.2": {
-   "jar": "sha256-Z6aktrkfPUUN8h53QX9AC+Zjvgz1KOSDSczDgc90s7A=",
-   "module": "sha256-LBXqycqNl7Q4LNOEMlHIrH7uIlbPfcPknsydE2t2z04=",
-   "pom": "sha256-IBZ1+nWRQy+yYIuQ0hgiPncyqU0BNG/ip1/GqbrLRNE="
+  "com/fasterxml/jackson/module#jackson-module-parameter-names/2.18.3": {
+   "jar": "sha256-N5ckHimfzem+K/XzpSrGG2b3SecVdHj1skbrWX6WLCY=",
+   "module": "sha256-kRB76S9bch8VtwCtgfr9E+vfI2dRqSYHzldYuHXKwdo=",
+   "pom": "sha256-T6a2oB7BPGZAXWNIa6nurP/SS9xwUpeO4Im5YOSkI+Q="
   },
-  "com/fasterxml/jackson/module#jackson-modules-base/2.18.2": {
-   "pom": "sha256-wVCoPSPNizMiqqSYmEh0J5vi3I1f4qN5B9P1arYOJpw="
+  "com/fasterxml/jackson/module#jackson-modules-base/2.18.3": {
+   "pom": "sha256-xKm+97Oqh0vwx69XAkRs9JuwLlGZuKrgNRs3Tri+lrQ="
   },
-  "com/fasterxml/jackson/module#jackson-modules-java8/2.18.2": {
-   "pom": "sha256-s6z7kQ0CPpOkGZr8zeH/nsX6sMVQ3E+WilBXEXrLCzY="
+  "com/fasterxml/jackson/module#jackson-modules-java8/2.18.3": {
+   "pom": "sha256-rehezbxjw22XyQcnNfQfeUGO+K0EA755gtr/9BxfruM="
   },
   "com/fathzer#javaluator-parent-pom/1.0.1": {
    "pom": "sha256-YRV0qFwGU9vwoDS7iJ9LrCZr0oZz6EZ2w2o6TNqWLfg="
@@ -1034,7 +1037,6 @@
    "pom": "sha256-Y9lpQetE35yQ0q2yrYw/aZwuBl5wcEXF2vcT/KUrz8o="
   },
   "commons-logging#commons-logging/1.3.4": {
-   "jar": "sha256-vC3+MvHvBlCeagZRRMGt97Qg6r8RqH8wvRJ/j6ozIBY=",
    "pom": "sha256-1L2jSJKqzL9PrTP8MjqKqQfvnXmYRlnaJJRMCoa/CGU="
   },
   "io/dropwizard/metrics#metrics-bom/4.2.15": {
@@ -1067,40 +1069,48 @@
   "io/micrometer#micrometer-bom/1.11.2": {
    "pom": "sha256-2qo2vb6vKmnTVi6A92D+f4bU02uUGsBbqhjPpGtkvhA="
   },
-  "io/micrometer#micrometer-bom/1.14.4": {
-   "pom": "sha256-nXV+Ip4mskymMo1BAHTVPvIgI+kpW+gxTPa+KnOvQ5U="
+  "io/micrometer#micrometer-bom/1.14.5": {
+   "pom": "sha256-paLdeg1baH99SzFS2qClo2ru4cqyRiR1lyRFEbAwwuU="
+  },
+  "io/micrometer#micrometer-commons/1.14.5": {
+   "jar": "sha256-6YSF/+y32Mya9Hz+Yn6ovziXkV3Q80s+OhkNaJaHW0s=",
+   "pom": "sha256-eJLWtZpradwyeterbZIJJHDLc2OgNlLpaA1B/c7pMOI="
   },
-  "io/micrometer#micrometer-commons/1.14.4": {
-   "jar": "sha256-a7D1b7iPZd20sIDj2AFl7rF0DyInuguKw4YQmWn36b8=",
-   "pom": "sha256-Iopw0QbpWwk7ZFDeCdjAL0A0WVJG53sjHHXD7BTef+E="
+  "io/micrometer#micrometer-core/1.14.5": {
+   "jar": "sha256-fAxV73/hvvW4lFNlXnaO4F/TWzgb1n+dQs/kg2IXTKU=",
+   "pom": "sha256-YHq1TfGdsoInclmotrvcP7Yg/An0rJYtLZoMiDm+EZw="
   },
-  "io/micrometer#micrometer-core/1.14.4": {
-   "jar": "sha256-0WPGmzji+fmhSz0bNuWonXuM8kekH8RK/VByw81k5RY=",
-   "pom": "sha256-szYrcvIx6yPw6tXDUwns7YVFwqoH3kbi67KGprBq3Ak="
+  "io/micrometer#micrometer-jakarta9/1.14.5": {
+   "jar": "sha256-CMDgYd9YWDrhG0sOxmTwIF5D27FszUFXHPBoJpgjgDo=",
+   "pom": "sha256-O8WW7DAedEQ1Mpqo6rLoW0zbq+Wwo8at8eJOsGJ53bU="
   },
-  "io/micrometer#micrometer-jakarta9/1.14.4": {
-   "jar": "sha256-jJj/s9G5SZJaxQyiWqyBDZWtddUVhftf6eDyVAYMW7s=",
-   "pom": "sha256-+VsGTGIBUZIznFycf5xchLc4SN0WdXNQ2uv+QpHMtxQ="
+  "io/micrometer#micrometer-observation/1.14.5": {
+   "jar": "sha256-fPv3FKvfN3nIIP8ZcSGZrJuuA9Lw6Am6jnTDZjwSEoo=",
+   "pom": "sha256-ni5FvQMZiF4btrvQdJAEXZttynip0gLyzbzHP4ISXfI="
   },
-  "io/micrometer#micrometer-observation/1.14.4": {
-   "jar": "sha256-KN1LABwU/BOwvEhTViEhSRZRiJWSTjzlKKYEIFsf8KE=",
-   "pom": "sha256-QbnNkGZsx11dw/SpucmoiXvE7eodOxvPpaKhsfa1GXg="
+  "io/micrometer#micrometer-registry-prometheus/1.14.5": {
+   "jar": "sha256-d8dzJVPiNGRJIhQxIbfSfMI2ht72A0i41ohvzT7a4kc=",
+   "pom": "sha256-Y6OeLDAlmF+/7uhXTbtEimjivkxtfCtg0CWa3dbzK7Q="
   },
   "io/micrometer#micrometer-tracing-bom/1.1.3": {
    "pom": "sha256-fprbb3oR0grb8tb/f7NMCJ9FGvQdM7uRjr17kcXszJk="
   },
-  "io/micrometer#micrometer-tracing-bom/1.4.3": {
-   "pom": "sha256-Kt0beCbiDPKM7J5vT+n00sjBl+PqXZQ1cVcQtlhu77Y="
+  "io/micrometer#micrometer-tracing-bom/1.4.4": {
+   "pom": "sha256-VlJh6zMDaInlrv3Q9IvH8JvV9gLmQ5/teEiIwxBGqOo="
   },
   "io/netty#netty-bom/4.1.115.Final": {
    "pom": "sha256-JdyLuDN9/BhsSfyM9PaltsfPQUY2L19EDaytzQ35dhs="
   },
-  "io/netty#netty-bom/4.1.118.Final": {
-   "pom": "sha256-kA94/W64xqZ7TJo52eXNlvnsonCxLXCQvFBX7+foKGo="
+  "io/netty#netty-bom/4.1.119.Final": {
+   "pom": "sha256-CDVn40YWM4soNBpaCUdd7HKmcnlppsR6JCs9Z08TW38="
   },
   "io/netty#netty-bom/4.1.94.Final": {
    "pom": "sha256-FLsEPt93HvaT1f9ezBRm913JFpjwSn+oIrMJPT0COdE="
   },
+  "io/opentelemetry#opentelemetry-bom-alpha/1.46.0-alpha": {
+   "module": "sha256-GjQNa9goWJPXYfeHLPEsGTdswKmIW2BKC7QMAJBkD7o=",
+   "pom": "sha256-e7+pLXcsgFkhRIUyfrJaoHHCjttvyp9uDWiVJNAWdYc="
+  },
   "io/opentelemetry#opentelemetry-bom/1.25.0": {
    "module": "sha256-RHe55WRW2h7ZM64ig4bOAbusBl2bVLSZ7cKI4rumzLk=",
    "pom": "sha256-VsipemuNS6DjaRVWdCMISrVTq++a+XTaGTXcIeXjCR8="
@@ -1109,6 +1119,18 @@
    "module": "sha256-FihOwxKoOYVg114KpIBTwXZNFk6w13f8BEC5s2xOtKE=",
    "pom": "sha256-oSv8/iZgecXMvL785RIts/mbE6u6KvrSKkztn+/oxHk="
   },
+  "io/opentelemetry#opentelemetry-bom/1.46.0": {
+   "module": "sha256-XOhJduf9T785pQun+mpctRmHwjsNRYVkL/RdlFfNJWE=",
+   "pom": "sha256-aJhHsqN67KZ6jySGrQWl8TEE2L35dv57YoJeb4y4KLw="
+  },
+  "io/opentelemetry/instrumentation#opentelemetry-instrumentation-bom-alpha/2.12.0-alpha": {
+   "module": "sha256-jn5+7wk+tYvTpbPqjEBU+djgAaSeKMgmja5bY/PdtK8=",
+   "pom": "sha256-CNbtDdftMSmWrbb20+e+Hn9oh7hAsNwMr1Iub6ut0lU="
+  },
+  "io/opentelemetry/instrumentation#opentelemetry-instrumentation-bom/2.12.0": {
+   "module": "sha256-pqUY8hXgvQljDZxFxSd8CrvWJ3zyMHqzkLbOFy4de4o=",
+   "pom": "sha256-PiwIbtrhgrPCBlKsnuPECT2tobh5mwyQvJOZmaCEPrE="
+  },
   "io/projectreactor#reactor-bom/2022.0.9": {
    "module": "sha256-BfI8ABvRI1lpnqe+Y6bRi03YWoqRZ/PxehkRrwI9t7k=",
    "pom": "sha256-agI/PfE5yap6gWUR1YSSnd0PXrhIeb+i46VRTFsXYJI="
@@ -1117,9 +1139,9 @@
    "module": "sha256-q9+I0toctizFQ+OgBJvN0/40JvOfqIH6/38OEifY1S8=",
    "pom": "sha256-sPfCTHH0Hlqqku03Pm1SI6HTXuKRMDgNhehmSnhPpRY="
   },
-  "io/projectreactor#reactor-bom/2024.0.3": {
-   "module": "sha256-DaIfB9EoPt7t/OVqll5tkgZ2bt39CjWr9oKLv1J/x5c=",
-   "pom": "sha256-LHuu9g6FJLrKuaFDYzev+SEVjYzukNw+AJAIZcGH4Fk="
+  "io/projectreactor#reactor-bom/2024.0.4": {
+   "module": "sha256-uG6hW/aErIvj81kWEPceNkKHJVTAh15/uPRBTA83Eww=",
+   "pom": "sha256-682HMXgOY9D7D6+jMNS1fNzcNMUKSimrdzssQv0gn88="
   },
   "io/prometheus#client_java/1.3.6": {
    "pom": "sha256-n/AOSQfYUE9Rt6u2o9wns7fLZQmOWb7Nt14TjjPHR0I="
@@ -1130,6 +1152,33 @@
   "io/prometheus#prometheus-metrics-bom/1.3.6": {
    "pom": "sha256-7F7SHKoBR1WFBiSTeY7gQUX7wUmkUNXFMWnASxUCg2A="
   },
+  "io/prometheus#prometheus-metrics-config/1.3.6": {
+   "jar": "sha256-Mubs8586t27ulO5pECeV+O2AAk0n/aC6QdVPJayIf60=",
+   "pom": "sha256-Ieq0w9C1LzeGO1glKJv/PrLPJN597MtEoB4fhtLlp2Q="
+  },
+  "io/prometheus#prometheus-metrics-core/1.3.6": {
+   "jar": "sha256-aB64+Qbb0w45a7abGu/3EaZS8UZOLIezaBP4ldEkrGc=",
+   "pom": "sha256-5kRcSCr+zm3m4zHT4MgjgPYSog2nLa+TDcCcEDFiu1c="
+  },
+  "io/prometheus#prometheus-metrics-exposition-formats/1.3.6": {
+   "jar": "sha256-UnxeIXZ5NPodf7D0WB9WAlT+Ff/1uGBG6z1mmuyK4AA=",
+   "pom": "sha256-kxpheprpV2McNvfkv7fctC+syYO9gs9G6bCStl5qC28="
+  },
+  "io/prometheus#prometheus-metrics-exposition-textformats/1.3.6": {
+   "jar": "sha256-LZ4DUDwrzRyRPypPgtLr74ud+XHG8i3nmT36vgHVdfk=",
+   "pom": "sha256-2lVnm4mHGy2y0TpOz3qlNDFl1NHaL1mGWrK4fXFmXHc="
+  },
+  "io/prometheus#prometheus-metrics-model/1.3.6": {
+   "jar": "sha256-UajadMA33dXJTda/yCjmC3SO/t4Nw/rm8YjU4Lvq3XU=",
+   "pom": "sha256-2Eb4QZjM2yLyVCM2EQQznUti+pPeLFkrOeZ1LfMYPPo="
+  },
+  "io/prometheus#prometheus-metrics-tracer-common/1.3.6": {
+   "jar": "sha256-904xijCq/inBaUiMRTX0FwcUYly1D8/VbChUw8X2bwk=",
+   "pom": "sha256-Q7HKkgPqveQdZHLlite5WjHBcRxDFERRtXft9zPchBk="
+  },
+  "io/prometheus#prometheus-metrics-tracer/1.3.6": {
+   "pom": "sha256-CftjJSvJmrLSzniTDwYrQ3q4F7eQ987qXdx4UQ946W8="
+  },
   "io/prometheus#simpleclient_bom/0.16.0": {
    "pom": "sha256-r0QdMpXeEacONf6+s9kZui7RdVJ1MWMyW5VNU1lNVcM="
   },
@@ -1347,8 +1396,8 @@
   "org/apache#apache/7": {
    "pom": "sha256-E5fOHbQzrcnyI9vwdJbRM2gUSHUfSuKeWPaOePtLbCU="
   },
-  "org/apache/activemq#activemq-bom/6.1.5": {
-   "pom": "sha256-fk/4LeeGcLrZD74VrPdpaxQXhx1tzOcEh81dEDOPb/0="
+  "org/apache/activemq#activemq-bom/6.1.6": {
+   "pom": "sha256-FcLWnzVyE9bjsHEq+H31cfDY21mE0RSwoiD/LnSdxUQ="
   },
   "org/apache/activemq#artemis-bom/2.37.0": {
    "pom": "sha256-3PCTU3B4SWQQBNVOxUE9OagScmm+OB9SVzkece6A3oQ="
@@ -1414,9 +1463,9 @@
    "module": "sha256-Ul0/SGvArfFvN+YAL9RlqygCpb2l9MZWf778copo5mY=",
    "pom": "sha256-Hh9rQiKue/1jMgA+33AgGDWZDb1GEGsWzduopT4832U="
   },
-  "org/apache/groovy#groovy-bom/4.0.25": {
-   "module": "sha256-dG8kZ2e5HjnAyjqGJ6sAbrN6UeJ4CZaxfdzYPtbgKAU=",
-   "pom": "sha256-/Jvxy9DlMd68PjZIc//LIk7Wrvp8bnA8Ze3Uqlsd7ps="
+  "org/apache/groovy#groovy-bom/4.0.26": {
+   "module": "sha256-b3I9IpHN+uqPpoZ/frp77Klvt4SQXfvikjG0eW7I6RE=",
+   "pom": "sha256-uJshtYixe2Q/ou7HxAbgoah541ctzuy9VU9aB+IfV4Y="
   },
   "org/apache/httpcomponents#httpclient/4.5.14": {
    "jar": "sha256-yLx+HFGm1M5y9A0uu6vxxLaL/nbnMhBLBDgbSTR46dY=",
@@ -1488,22 +1537,22 @@
    "jar": "sha256-0K8/1yIvs+GDcqKO96mFlaP31F4M9a0w+RethhLB3bs=",
    "pom": "sha256-Di6ucXVvw1IVGAhuAxd7qKFthU2nuEK0VWQx3bletr4="
   },
-  "org/apache/pulsar#pulsar-bom/3.3.4": {
-   "pom": "sha256-Lq9yAYYXgnT0vEDDExOqjFRQ5490emTfZGgy/mlSyGA="
+  "org/apache/pulsar#pulsar-bom/3.3.5": {
+   "pom": "sha256-CZnz78BPOm5NpFyV1uc0LelPTEhagT7UL7254buDixI="
   },
   "org/apache/santuario#xmlsec/2.3.4": {
    "jar": "sha256-VRPnQX7cHrcYitxN4DEukxVr18ptbB5gctPgAG3v/yM=",
    "pom": "sha256-Ez/s/gIYho799ZY03YaS9/Ke5uLeQynWdwDJF6OE7kA="
   },
-  "org/apache/tomcat/embed#tomcat-embed-core/10.1.36": {
-   "pom": "sha256-VkZBy59xw+7w2I9eoyg1mmLvdtvXBkK1Vec/O+fWPfQ="
+  "org/apache/tomcat/embed#tomcat-embed-core/10.1.39": {
+   "pom": "sha256-JtS19rDnpU3wkmk/Slw70gThqLeGLb7AYCCNI9usmMU="
   },
-  "org/apache/tomcat/embed#tomcat-embed-el/10.1.36": {
-   "jar": "sha256-0V18O4kS0SAIl9BhnOP39dVhlTTuKMIEmvvegj5dHSI=",
-   "pom": "sha256-RlthOHJQAnNzFighiyiycwiPakYRKXgIuXIgrZ8RTKE="
+  "org/apache/tomcat/embed#tomcat-embed-el/10.1.39": {
+   "jar": "sha256-3pk6Worwtspkc7pZuVAm197ZPeOhaD2ft3U7e3bTjuc=",
+   "pom": "sha256-uFrOeQ2wGObr4e2pJ244LxYDJijX1Kz+zVKAlgkzPKk="
   },
-  "org/apache/tomcat/embed#tomcat-embed-websocket/10.1.36": {
-   "pom": "sha256-8ud7PokSdimZj6W67TkClpkMfMO1HH0navA/CHzoP50="
+  "org/apache/tomcat/embed#tomcat-embed-websocket/10.1.39": {
+   "pom": "sha256-SGMUZiaKsLBcFLJSswgd7MkhLGRaLTTjmWKiyGMdFEg="
   },
   "org/apache/velocity#velocity-engine-core/2.3": {
    "jar": "sha256-sIbO6P2Bg+JAtK/PVP447DPdjrDaQUY25b96pNmFZik=",
@@ -1531,9 +1580,9 @@
    "module": "sha256-4IAoExN1s1fR0oc06aT7QhbahLJAZByz7358fWKCI/w=",
    "pom": "sha256-MjVQgdEJCVw9XTdNWkO09MG3XVSemD71ByPidy5TAqA="
   },
-  "org/aspectj#aspectjweaver/1.9.22.1": {
-   "jar": "sha256-zS3QHsJCTAVmnfTVV/bGzX7YewUlfuPIZrTFsRaxing=",
-   "pom": "sha256-+G594K2zLOtcEF+YOz0as0AWYTEpmwtfqz7ccCWaaog="
+  "org/aspectj#aspectjweaver/1.9.23": {
+   "jar": "sha256-LxSxL6e6EJdl72yAioo8rC7uWUByP6Wp0qmUNfRAv98=",
+   "pom": "sha256-ASeiTmBszQFtN9ZDU/tYBnorIjP0HXzqYzsZ8AArzd8="
   },
   "org/assertj#assertj-bom/3.24.2": {
    "pom": "sha256-EqxGrmTTYl80S79kKrVvoC4Vuu/lPvX1sGHhJLSEYgA="
@@ -1628,136 +1677,136 @@
   "org/eclipse/ee4j#project/1.0.9": {
    "pom": "sha256-glN5k0oc8pJJ80ny0Yra95p7LLLb4jFRiXTh7nCUHBc="
   },
-  "org/eclipse/jetty#jetty-alpn-client/12.0.16": {
-   "jar": "sha256-KP+VaFNkg6+YRLBqhAr5D/Ia1FSa7ihAcOxhQGAwVTE=",
-   "pom": "sha256-4LpkYiL441FqKT2aXWnFVwbvwzKoQDxEfAlkRmVTPh4="
+  "org/eclipse/jetty#jetty-alpn-client/12.0.18": {
+   "jar": "sha256-5Dx8Wky7YFCJg1tNc8CUdor5Zeukv/cC+QX+F1C8OEY=",
+   "pom": "sha256-mGZ/R0Cth7iUaorC/nyIIcD3merBgN5G37fIgQMoxwY="
   },
-  "org/eclipse/jetty#jetty-alpn/12.0.16": {
-   "pom": "sha256-64A+e2Tf3wbzNi2CBhDQ2Zu9T1vouZcpOpGvAO9aYGQ="
+  "org/eclipse/jetty#jetty-alpn/12.0.18": {
+   "pom": "sha256-uRHosPQLvq3gTDcqYufCiNCHd4lMg9Bso+y/80Qpe88="
   },
   "org/eclipse/jetty#jetty-bom/11.0.15": {
    "pom": "sha256-+ksNDeuvyR9Q++wI7+RkInAzTzeOg562o1+jdqoaLPg="
   },
-  "org/eclipse/jetty#jetty-bom/12.0.16": {
-   "pom": "sha256-3Ncg/gv7BC5d+ZiHcy0n2DFRxe4G7JnA1AAgUMEUKE4="
+  "org/eclipse/jetty#jetty-bom/12.0.18": {
+   "pom": "sha256-lEijD9eZ6wpUZCTuAmTWdQuFahMpXxtm+l7BZz88cBM="
   },
-  "org/eclipse/jetty#jetty-client/12.0.16": {
-   "jar": "sha256-DVN1yDpgNi8iJa4G1IN0Y5QvOcW8a9gxcrStKu8o3yk=",
-   "pom": "sha256-vzBGxtBCkQ8ybVyKHNyJItzV5Z7MJ133VDei6YXofZQ="
+  "org/eclipse/jetty#jetty-client/12.0.18": {
+   "jar": "sha256-8GHqCQR0RaeRd1kfAQPe/w4L3zUgJ0YvCUz+SG8O0w8=",
+   "pom": "sha256-jYsWmldqS368kElY4TIwfHOZB2ntM2oqnxddy9nwYi8="
   },
-  "org/eclipse/jetty#jetty-core/12.0.16": {
-   "pom": "sha256-lBeb2laCzcfJRHH1iNuu1Nsaq8CxDQwsZLEGRaGnFdk="
+  "org/eclipse/jetty#jetty-core/12.0.18": {
+   "pom": "sha256-m0qJW6rnHuJ8TrP9J+iQNiqB5lqOXqJDw3/6QaBJez0="
   },
-  "org/eclipse/jetty#jetty-ee/12.0.16": {
-   "jar": "sha256-G3lfQ+DCi01peVcqGwpxntVgBSvqIKPj3FLMdeRWH38=",
-   "pom": "sha256-gFBXdu2iQj+3XvPfp0XhMuRrpbM8cnuhTIaZHZ0F6TU="
+  "org/eclipse/jetty#jetty-ee/12.0.18": {
+   "jar": "sha256-wmmLkpzVotASLVyca+Xarrvj+7iYTpJYguJ3cWoUgG8=",
+   "pom": "sha256-OL1elncT/MDZra1KUc4DHtMBKV4189Sld8FPtIcpFb8="
   },
-  "org/eclipse/jetty#jetty-http/12.0.16": {
-   "jar": "sha256-sHUbPdmoq8eboMUGFhOEPbodLOIxBX9TrT0DjKiI37A=",
-   "pom": "sha256-FyG2zUtSiTXUhC88/3xKzRZlCh+D96wdxmcRYwLvtXs="
+  "org/eclipse/jetty#jetty-http/12.0.18": {
+   "jar": "sha256-ZAz5UOutH4jVqW5GVIo0/42kGLYXHivC4w5z9JERsGg=",
+   "pom": "sha256-ugkOUMVGzQh1twAKz2/QzMPki82VcU284q+9BVLhzTw="
   },
-  "org/eclipse/jetty#jetty-io/12.0.16": {
-   "jar": "sha256-yN/S2I00vlRhQX8iVr4MyGiGXEWBX37g5And2HLw6E8=",
-   "pom": "sha256-Uk4TYvU78k2el7i921Z33qPaWHLUaUizTY/DDNvtaGM="
+  "org/eclipse/jetty#jetty-io/12.0.18": {
+   "jar": "sha256-JSjDJAsGFf1zXvZ4Je5816L0MOQF/Vfu11Y3fS0HAqc=",
+   "pom": "sha256-rXTNc+C7Vk7631bMUBjMzl3y2zIlU0jmB4P81MGNUXQ="
   },
-  "org/eclipse/jetty#jetty-plus/12.0.16": {
-   "jar": "sha256-nNw/BQqSr4qipgH6hG5kmztg6Bo0UOlwp8zC2m9kv4o=",
-   "pom": "sha256-zszauTmhsSOjFB7LF+ihOahpJMjIom3BlzAXua3BNxI="
+  "org/eclipse/jetty#jetty-plus/12.0.18": {
+   "jar": "sha256-re2+4lQU1PK3b2QbNGyXmUlOOEsuFPVd+Cc/SPkLa+A=",
+   "pom": "sha256-GkPHKbDvK3tfHrn9y6m032a0D5msXWWE/ZNj1bVxv3Y="
   },
-  "org/eclipse/jetty#jetty-project/12.0.16": {
-   "pom": "sha256-ZxSrN8Z8cMCyfFrYlcWMtvBuEUTxkbWwqv0FZwWvRkE="
+  "org/eclipse/jetty#jetty-project/12.0.18": {
+   "pom": "sha256-PzY38CDKMWMCrkwGh45p66AbkarZMQ7iKS/H1e5qrYw="
   },
-  "org/eclipse/jetty#jetty-security/12.0.16": {
-   "jar": "sha256-em1bLQ7bG1AStVEKgEEcf7S5hEs4eZONO26azjubaHY=",
-   "pom": "sha256-v/ySNWOLTWpxRJ58jFJO1tCnF3xeykfRePgpaJ5Q88c="
+  "org/eclipse/jetty#jetty-security/12.0.18": {
+   "jar": "sha256-6YUHv0wnOyKte/VJEAMtCUipuoOFKSYPG5Go1gx2t0k=",
+   "pom": "sha256-XXPWb6k+qBC2WcDsFXiv5cmJHjC+lhqyU57lPuCAPGk="
   },
-  "org/eclipse/jetty#jetty-server/12.0.16": {
-   "jar": "sha256-nj8XynMhVO4sZ8wrw0DzIrKTNfdNZffMAQTC6c3GZA4=",
-   "pom": "sha256-Cy0QsdTqB7YWxfOaXpCt/IdXZlKZLzyEjL9FB8XOHSM="
+  "org/eclipse/jetty#jetty-server/12.0.18": {
+   "jar": "sha256-EYyPeE/8v0pp4QGLhx/Tls1OxjH8b3ZP6Vi+sJHlBWg=",
+   "pom": "sha256-YpS+SZdLQx6r+HKJr3pp/W+O3o5UDBBFMnsWfmdabFw="
   },
-  "org/eclipse/jetty#jetty-session/12.0.16": {
-   "jar": "sha256-XX39JMlEcsNoRBSIeRQSox6kdq1PHZKGtPWALF2FUUs=",
-   "pom": "sha256-I6B5lpaZEspv7ZQ55nvlC0VGxsfXaQLnXRS7jbqUjNM="
+  "org/eclipse/jetty#jetty-session/12.0.18": {
+   "jar": "sha256-tpgAZB8emtwVlA278iZQb0FU9UOlKgNiaOXimPq4X4c=",
+   "pom": "sha256-TKx1ZJX/Gj7G8imAW6Mtg4XxkJBmGuuEWAzLtQmWKu4="
   },
-  "org/eclipse/jetty#jetty-util/12.0.16": {
-   "jar": "sha256-oD1DwZSZPrtNUfv+f+KRNNeGOyhwg4Du7dEXl8g1Q88=",
-   "pom": "sha256-bl7WF83htpxIgRzJNh7A3/elQTHfAWIj8bOS0x6GJFk="
+  "org/eclipse/jetty#jetty-util/12.0.18": {
+   "jar": "sha256-xMnnQ19/AFp090bZSVLhSOyAM1biDJnm1GpS+Jbh5BM=",
+   "pom": "sha256-oKk+PMa8REc5a5esU0q/zVBaXjzykXeplG6MlV+1ycw="
   },
-  "org/eclipse/jetty#jetty-xml/12.0.16": {
-   "jar": "sha256-qDT0DhfHg6n1m7fuCigGJsfaz25+4+k9wLaSemqr39k=",
-   "pom": "sha256-zu/+SzcPZ/v6xXEDEIaZqqAQnMSj9uWaP4bIL5Kw+iU="
+  "org/eclipse/jetty#jetty-xml/12.0.18": {
+   "jar": "sha256-TCKAUNag4P/yKES6uWB9L5CTw59vrqaN7FMCREirRBw=",
+   "pom": "sha256-xVFoYaKy83hwWpiJTKC8iwVxHUsltPJ74QGMxgeWOz4="
   },
-  "org/eclipse/jetty/ee10#jetty-ee10-annotations/12.0.16": {
-   "jar": "sha256-CK2WowcdYWHyO1oAx2Vizko0qDswAO1tVycHh57bi0Q=",
-   "pom": "sha256-9IK0qqZXa3RmKFMxzx9OGbVKAp/98Bq6/9ac1vsOyLA="
+  "org/eclipse/jetty/ee10#jetty-ee10-annotations/12.0.18": {
+   "jar": "sha256-bd/ghhR+tkhWDDnMbsLaoqohqXg6UhzCQhRamlsN3js=",
+   "pom": "sha256-3odv/SXW3ht3BxVv+0BVEKP2J+T7mCZ7vTz+K7bD8QI="
   },
-  "org/eclipse/jetty/ee10#jetty-ee10-bom/12.0.16": {
-   "pom": "sha256-OVZOMc7Xe7BSEXqSJsfdeq+bZj48hw6MhrrVC9El5sc="
+  "org/eclipse/jetty/ee10#jetty-ee10-bom/12.0.18": {
+   "pom": "sha256-sPU4NYiv//iVCgRyxA/4I0oKfP74z1SkwtOuD3iax6M="
   },
-  "org/eclipse/jetty/ee10#jetty-ee10-plus/12.0.16": {
-   "jar": "sha256-c+dEGiTi16t57QkHua1z5AFacm5/Jqm1TDK0BUFXYOY=",
-   "pom": "sha256-NskjRadmzN/Z6siw0vmbXPpE6dzQTTnIWu+zCq/VKBY="
+  "org/eclipse/jetty/ee10#jetty-ee10-plus/12.0.18": {
+   "jar": "sha256-IOdLhOf1hHldHfJGAHu/EimzXm4yMbdnhwe1lp6e9VA=",
+   "pom": "sha256-5IFAwkhVHc+lG6FGTKqAOgkxELZa0HXS69XZ5VnJj3E="
   },
-  "org/eclipse/jetty/ee10#jetty-ee10-servlet/12.0.16": {
-   "jar": "sha256-GKbEEHQGGg/0QNYYtD56syjoEibsIcTWpNU7kLLJSlU=",
-   "pom": "sha256-5OA3uGqQOgMbMqU4PKeqUMPoyMl+En/XjGnpnIv1KJw="
+  "org/eclipse/jetty/ee10#jetty-ee10-servlet/12.0.18": {
+   "jar": "sha256-6qmY/YVNZP4WHIItIfB0WYaVTbXIF657g8OxPpSqPgY=",
+   "pom": "sha256-8OGv7q6bfIHYN5R78W48nEemB9/P5hW0pUTMlY7cSXM="
   },
-  "org/eclipse/jetty/ee10#jetty-ee10-servlets/12.0.16": {
-   "jar": "sha256-xadQJp9mMAGD3E6nrhWKILkz53M/dxjUs7fQN8COVvE=",
-   "pom": "sha256-X8lSKyISayHKzJ3yqI06aQTUxmeF7r9HinVkUfqyeOk="
+  "org/eclipse/jetty/ee10#jetty-ee10-servlets/12.0.18": {
+   "jar": "sha256-Styu2zpd11xV40WwTEV+JNopMxJWPNCEdO+NWgsBnQ0=",
+   "pom": "sha256-EwdCGE8xfk5rbkA6PlUizGw25oaz4G0f2LPrMiqqzoQ="
   },
-  "org/eclipse/jetty/ee10#jetty-ee10-webapp/12.0.16": {
-   "jar": "sha256-dD3+SAVuYzgXHKWsBdef3hOJFINo2XZOhdrB0bym7eI=",
-   "pom": "sha256-GlqaFt4h9jIaWR/B+QxiZ/eXNNv3d+5R33jZUTCwLOw="
+  "org/eclipse/jetty/ee10#jetty-ee10-webapp/12.0.18": {
+   "jar": "sha256-wDEV7bSmgr20nsgkXwrNfs0lgFyvL73VDurDQtVq8lA=",
+   "pom": "sha256-A3Zjd8xsEhRJ5/2Q+3EVkylVp/sw+8lYsod99WkWCjk="
   },
-  "org/eclipse/jetty/ee10#jetty-ee10/12.0.16": {
-   "pom": "sha256-+Lp55YwQldbCd66Yr3Y5KSo7s3hVn+iptO4MFKr64PM="
+  "org/eclipse/jetty/ee10#jetty-ee10/12.0.18": {
+   "pom": "sha256-R7SD8458sfXw2IMRgShtA5fVxoXEnyT5zwGffbllnYk="
   },
-  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket-jakarta-client/12.0.16": {
-   "jar": "sha256-LPLk5FCiimS0lnML3GWuaq1BQH+0qxvxlcS4KdGLHc0=",
-   "pom": "sha256-gM/VzBEwr0Z4MuAc5iZ+X8IzPUz483lEZ4+MlgnflQ0="
+  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket-jakarta-client/12.0.18": {
+   "jar": "sha256-Oa44yVV/58qqHxvE0XzrI3HCwi4EFC4rag+4hSVsf1E=",
+   "pom": "sha256-H8iMnxBsPw8Dtm1Kmi9/4SOIFbbxAymnuSDl7/jfV3Q="
   },
-  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket-jakarta-common/12.0.16": {
-   "jar": "sha256-sBWjKECHarWncsLbFL1qbH5WjuvO/T4MbF2E5r+aPKI=",
-   "pom": "sha256-x1H2CBdEnOk1ea1fhKGO+i+3S5RZa/22pgSZnjlNlRw="
+  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket-jakarta-common/12.0.18": {
+   "jar": "sha256-IL+cS89DzkD28ieaZ4kakwLE7pWNibMkpnWqjClhqgI=",
+   "pom": "sha256-upUKLD7ayY2ViPISAVUNWSsNufYihYODgE3h6aVGoXk="
   },
-  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket-jakarta-server/12.0.16": {
-   "jar": "sha256-uRgs1XH8+oPlXFyeoulewkRyo5YbvrUw8DzMKPSs0ro=",
-   "pom": "sha256-VCSz+PJHUZusjLyGvIOXATzzVr/ds3eE5uhCusjAGsc="
+  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket-jakarta-server/12.0.18": {
+   "jar": "sha256-opUxgkIkjRa3777/md4s57loryuUAy2zscVlhqx47PQ=",
+   "pom": "sha256-F+x/0DMObuuqnmsPXAYbX36pstF7ViweXx+7xRX8x3Q="
   },
-  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket-jetty-server/12.0.16": {
-   "jar": "sha256-C0AfdYY4Ig7xt/iYxcjI3JaczCvzkY4IaxzJrha/cjk=",
-   "pom": "sha256-266XXEc9+FWvzqC5ovDkwaPsvexWcQ8INHGS32yKJiM="
+  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket-jetty-server/12.0.18": {
+   "jar": "sha256-cguolyzpCLtvM0bnY1M3tzsj8bHJa/7W2L+fTy/NGwI=",
+   "pom": "sha256-NlnjfQULr9NbmrZ/P0IcfN/x4Y6a5y3KdYLrADKT4r8="
   },
-  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket-servlet/12.0.16": {
-   "jar": "sha256-l5N2trxYP6ZwvSAL538E9rzglF0uYTeMBPT5FjYk7eI=",
-   "pom": "sha256-Tm0M2gO/ogZV8IFD3WznYqqfMp/3p0UcvBkuOoQZ7JE="
+  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket-servlet/12.0.18": {
+   "jar": "sha256-wQv9NLQEL96hZ3FSCirHoB4zlLSDMW6DQyyOpsZsf0U=",
+   "pom": "sha256-B+XgbkM/y8xzWT8y3c7vSLUjyshmxI4g95LjeeC8x9k="
   },
-  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket/12.0.16": {
-   "pom": "sha256-fcFWMu3wU0kLeweOScDiYJHxbEuNqTvlEOgYccTKE5Q="
+  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket/12.0.18": {
+   "pom": "sha256-FJuGgFyTecjCuiXDc2Qt28TrbqPzEMkT+Op3HxxVDKI="
   },
-  "org/eclipse/jetty/websocket#jetty-websocket-core-client/12.0.16": {
-   "jar": "sha256-DuBPMGrAdZmA+LgeJYWtHKpK6tffIvGlJ3JkstWtZDE=",
-   "pom": "sha256-4P099As8ptFU0umiqWyX963bz7kIzKbBjoIdj4D8Bdg="
+  "org/eclipse/jetty/websocket#jetty-websocket-core-client/12.0.18": {
+   "jar": "sha256-1n05bNy2c9YHQvgOQoELkZPdnyruwmknFKzeyn375jQ=",
+   "pom": "sha256-owj8h3nOG6trI7LgVPywCabhziY7giO/feTnjuRqdCo="
   },
-  "org/eclipse/jetty/websocket#jetty-websocket-core-common/12.0.16": {
-   "jar": "sha256-vr5vrG3dQEe9czS/QzYsf10UBCgu+GbKawkpUPbB+pE=",
-   "pom": "sha256-sFLjOQiQxL4pHsmj7ccZE5AgziSY4lWOPvcRyKBWIvU="
+  "org/eclipse/jetty/websocket#jetty-websocket-core-common/12.0.18": {
+   "jar": "sha256-Qn7CQrxXwCY43RnCyNS/ZuvupSrlitbWqbQBOviLsgE=",
+   "pom": "sha256-uE3iWImyc8RSCPUc57WihEJ8R5jpMA10AkcMRdARIzI="
   },
-  "org/eclipse/jetty/websocket#jetty-websocket-core-server/12.0.16": {
-   "jar": "sha256-A64u73um3byZBqVwp9bLrJvyQ6oYnweT7PHdQnEbLJE=",
-   "pom": "sha256-qacaU3C2MIlj/qhHbuasocJW2Afsb47aEKrU+taBDYQ="
+  "org/eclipse/jetty/websocket#jetty-websocket-core-server/12.0.18": {
+   "jar": "sha256-aYFjpUXiHeDWozDwoIL4HU6WmIcDvqSIGCX8pL0h1vQ=",
+   "pom": "sha256-vHc35FPruSa1wnLw1LnNANoZ15LdfdDzWjrKRbtkO7Q="
   },
-  "org/eclipse/jetty/websocket#jetty-websocket-jetty-api/12.0.16": {
-   "jar": "sha256-TUt/CghIvl31XJn+ySMgLVwRe2DXudlkKwlTTjJ0R30=",
-   "pom": "sha256-h5BtC8qe/E9K/onx38KwTcfxnUpfvDLxCQexwPm5YIw="
+  "org/eclipse/jetty/websocket#jetty-websocket-jetty-api/12.0.18": {
+   "jar": "sha256-ndwN5HS8wGW1y7RoK7LzoD8hTncmh1LHHwgqJmg0Mco=",
+   "pom": "sha256-VgPHA2ssyUodwAHPJpzAoRa3EP476BHpBUHHGamjEF4="
   },
-  "org/eclipse/jetty/websocket#jetty-websocket-jetty-common/12.0.16": {
-   "jar": "sha256-i+xAy3tWtmoYcClzTyiEpBkXSqHjOw6NeLgsmBxtRZo=",
-   "pom": "sha256-kjtaWh27dwZxxdVm7RzxBHUp5P3RkR1YZy/lmSLk4aI="
+  "org/eclipse/jetty/websocket#jetty-websocket-jetty-common/12.0.18": {
+   "jar": "sha256-Cgtx3a7XK49xxH/jfM7aHrrPquaQIAONEux14nkbFc4=",
+   "pom": "sha256-b8BWGKaXp82u6kYuHzahV6r3TJQsysIaz4YHeKt1caE="
   },
-  "org/eclipse/jetty/websocket#jetty-websocket/12.0.16": {
-   "pom": "sha256-WYu9Bbw1dqT/RHIulEAvIinmaQ2xDkLQPvLPggNOad8="
+  "org/eclipse/jetty/websocket#jetty-websocket/12.0.18": {
+   "pom": "sha256-etesYt8KvkGmxpodrxukOJWJafVLWb/KzTuV7w3gOhg="
   },
   "org/glassfish/jaxb#jaxb-bom/4.0.3": {
    "pom": "sha256-Zg8EhAYlliYXiumpcrA86VFmXDPDM8q0U7EXi40NJBU="
@@ -1796,9 +1845,9 @@
    "module": "sha256-sapyAvw/Z9IgZpA9Ph63BS7hD0cyKhy5JfovRJ8lruM=",
    "pom": "sha256-ZvbmB7MHQOORmJglpa4HamyHepm3jrBUqBRmUKr/cus="
   },
-  "org/hibernate/orm#hibernate-core/6.6.8.Final": {
-   "jar": "sha256-CXGQkRcgKJZPRK5XxyaxKthHOC8m7wIZgJcsSFhgko4=",
-   "pom": "sha256-f+FpWnl5ExvuPi9Fm5BqWnRyQJwmHTV7NaSixh1BeJ4="
+  "org/hibernate/orm#hibernate-core/6.6.11.Final": {
+   "jar": "sha256-8PjzZCXoGRngEHTEDys3P6huOtweXm7XkrBLZofgdmA=",
+   "pom": "sha256-mTGR3tnzybF+L6SqcV4yx18KE4mie5vssjLqOy9Z3gU="
   },
   "org/hibernate/search#hibernate-search-bom/7.1.2.Final": {
    "pom": "sha256-BAbGloTq1BCta0E1tShrtggnsLWiEdXl0T0iM1lATPA="
@@ -1809,8 +1858,8 @@
   "org/infinispan#infinispan-bom/15.0.11.Final": {
    "pom": "sha256-l1ZGl2WLzh5IwN06lHdoxhNyMtYVGVhBQhz8Q7GE6Cw="
   },
-  "org/infinispan#infinispan-bom/15.0.13.Final": {
-   "pom": "sha256-r9hOQe61uJa8KR6xgf6RwISZx72ZAShlUQhScQPjpkE="
+  "org/infinispan#infinispan-bom/15.0.14.Final": {
+   "pom": "sha256-Zf+BVhyv+gTTu4z0zZvKxlo92YG19ayVu/gEYns362E="
   },
   "org/infinispan#infinispan-build-configuration-parent/14.0.12.Final": {
    "pom": "sha256-WTir5k+BZwjr5C5mlla+UltuhfxMyAh3OkVqnp6ne6I="
@@ -1818,8 +1867,8 @@
   "org/infinispan#infinispan-build-configuration-parent/15.0.11.Final": {
    "pom": "sha256-utwbV7pKcUvVQfHty5kdfpBpDLJCNO8kd4ju3eO3jgo="
   },
-  "org/infinispan#infinispan-build-configuration-parent/15.0.13.Final": {
-   "pom": "sha256-XzR8kQ11k2IhmsWXDyJVwiIAXJnIjwjRVffqpSznad8="
+  "org/infinispan#infinispan-build-configuration-parent/15.0.14.Final": {
+   "pom": "sha256-Q164DFInvsRbB1WBQUrJ9Fz5gJ4lY+HIUeWlSTFnTG4="
   },
   "org/jboss#jboss-parent/39": {
    "pom": "sha256-BN/wdaAAlLYwYa9AfSgW2c3mZ5WsrjdqBUvf6Lox5mQ="
@@ -2040,19 +2089,19 @@
    "jar": "sha256-cZCVwH1CA5YTINpZNEHYs7ZDwY6x2Bqpjqkzu36zUbo=",
    "pom": "sha256-xqiAc3trPIon2aBcYEhTanpwuzUMuR3OIza2cQorpig="
   },
-  "org/slf4j#jul-to-slf4j/2.0.16": {
-   "jar": "sha256-Dy7DluopyaRAiQ0fCf24L91XS0eymENXZCNUUcGThh0=",
-   "pom": "sha256-ZrmCqPWdeK480y5UaMHUjn78wYZruIPYqYgE2E3rZn8="
+  "org/slf4j#jul-to-slf4j/2.0.17": {
+   "jar": "sha256-p6/NI7nP0UdeVclPlDuAjFkiA15+LCpcZaSHpBBrxTg=",
+   "pom": "sha256-OMMwoKtfCT5WK1L7Ya7GMK4cH5FAbjz1R3UEXlzPbAM="
   },
-  "org/slf4j#slf4j-api/2.0.16": {
-   "jar": "sha256-oSV43eG6AL2bgW04iguHmSjQC6s8g8JA9wE79BlsV5o=",
-   "pom": "sha256-saAPWxxNvmK4BdZdI5Eab3cGOInXyx6G/oOJ1hkEc/c="
+  "org/slf4j#slf4j-api/2.0.17": {
+   "jar": "sha256-e3UdlSBhlU1av+1xgcH2RdM2CRtnmJFZHWMynGIuuDI=",
+   "pom": "sha256-FQxAKH987NwhuTgMqsmOkoxPM8Aj22s0jfHFrJdwJr8="
   },
-  "org/slf4j#slf4j-bom/2.0.16": {
-   "pom": "sha256-BWYEjsglzfKHWGIK9k2eFK44qc2HSN1vr6bfSkGUwnk="
+  "org/slf4j#slf4j-bom/2.0.17": {
+   "pom": "sha256-940ntkK0uIbrg5/BArXNn+fzDzdZn/5oGFvk4WCQMek="
   },
-  "org/slf4j#slf4j-parent/2.0.16": {
-   "pom": "sha256-CaC0zIFNcnRhbJsW1MD9mq8ezIEzNN5RMeVHJxsZguU="
+  "org/slf4j#slf4j-parent/2.0.17": {
+   "pom": "sha256-lc1x6FLf2ykSbli3uTnVfsKy5gJDkYUuC1Rd7ggrvzs="
   },
   "org/snakeyaml#snakeyaml-engine/2.9": {
    "jar": "sha256-L3qVdGG21wwABeLDW3ihyXvvbERnBMDuk5POmOSVi6g=",
@@ -2079,35 +2128,35 @@
   "org/springdoc#springdoc-openapi/2.2.0": {
    "pom": "sha256-Los3sS+E+doEZrqeLfbA2nneG1cyCSPFNW/oXbE0d2w="
   },
-  "org/springframework#spring-aop/6.2.3": {
-   "jar": "sha256-Xm/D2pDBlD8vzl8G7wTVhhh84AYv4YbYCs1TEJBlIF0=",
-   "module": "sha256-d+iEAqslnThkE8TPOXkCkwMZi5obLUu2rimqtNK2CCo=",
-   "pom": "sha256-VRti3MYad6IXIblFh7Y9WEH7+muksnjvys0Y9iftLsg="
+  "org/springframework#spring-aop/6.2.5": {
+   "jar": "sha256-395Y5bJ34S5GTV8NfWDEnOEMltqUqjKhlqhxFGevfdg=",
+   "module": "sha256-f6Dxb2n+7LNO34y3IH1gjPpX915HPteyldfPup6/pzE=",
+   "pom": "sha256-gztBWu9TrsbeBwyLPxbR2Oe5s05u3iITZqkgUeDr464="
   },
-  "org/springframework#spring-aspects/6.2.3": {
-   "jar": "sha256-7xt1sh9maSeZ+wQX8h2aZrzNrVwoTfp7GpFPJDVLbMc=",
-   "module": "sha256-cgMckfU9noGTXWnxa4LsMMuEHDlQhHcxbgv17METSC8=",
-   "pom": "sha256-ndJ4A29IgPM4IVfnx3LVukovzr9LM+eyshgEG5z8QFk="
+  "org/springframework#spring-aspects/6.2.5": {
+   "jar": "sha256-T472n/xMs9ZRWWoA9Tsp3IE+QOdVI+1SE1R+ILR9jY0=",
+   "module": "sha256-m2Mfr9pqsDBYvRgWKNuqmpCmdoPr/XG8VR7QiuO8A0c=",
+   "pom": "sha256-/f3/3OATylEIH3FHjCJL5MV3Sp9xaAhFtxGi0ngb4io="
   },
-  "org/springframework#spring-beans/6.2.3": {
-   "jar": "sha256-TiidbAqj6nRjMAXa4G18yCdRDluEDWi/zr3PC902P0Q=",
-   "module": "sha256-EWFFWz8fdZBPyJkJ1i5EVsRpnowfy4YNgUuxRNk3ufQ=",
-   "pom": "sha256-SmG8k1Xjh6DOqeaYtqdBZy9fnb3iNclhq4pe6B0tGoY="
+  "org/springframework#spring-beans/6.2.5": {
+   "jar": "sha256-Y/f/ZKchh9ccQC+Md8X+a6nTjgNGXk+aYBw1IiZQUdQ=",
+   "module": "sha256-5F34QHwHIM870oc5E3wmxlPAUrg+TIenuT93XsVACbM=",
+   "pom": "sha256-ljzIyX+2b5jjYtGyMAfO/yy5ptvQcm7LWMNyS5YsxJE="
   },
-  "org/springframework#spring-context/6.2.3": {
-   "jar": "sha256-U/7qbYxholCJ2MR0xPkuvSTw7361Ls2vRvEemiU/204=",
-   "module": "sha256-L0yecr5CWZq6HY9cs7fpCZP5nTTRGKP7Uk5g0sxSTJA=",
-   "pom": "sha256-zOZ14OTcExzMcrFc55sCCloeZOs5mPKw9qeWV1xdGHk="
+  "org/springframework#spring-context/6.2.5": {
+   "jar": "sha256-IZQeDJ8jMQx4QD81piSyfzoTAfHM9d4lDXR4lW57q1E=",
+   "module": "sha256-XMaESKC/guHdXkrE+UwDutYJCsjV78j405IIwZT+H+k=",
+   "pom": "sha256-E2zENI5nYWgl3gvzfj/nSx4fGaisOd8Pqs4p8ZK0syM="
   },
-  "org/springframework#spring-core/6.2.3": {
-   "jar": "sha256-SVMWhN8jBPDmEfd1+rp5Jzx3UE632FZZLYMOI4np6xQ=",
-   "module": "sha256-qn+EiEW+ahEMm9rPFRSfnp4wTaRS/oHqEbcb0uQbxtk=",
-   "pom": "sha256-iiURsdM4PfstvI0mmPlzR4LvZ8wg4e26hKEYrRFERvI="
+  "org/springframework#spring-core/6.2.5": {
+   "jar": "sha256-TO4Czy0CJ8Hxv7l8Ltwp06+DuTyD0Is45Zh8P6D+Tx4=",
+   "module": "sha256-L8IU0itA9AB9/adE+FHn755yjRgoYFfw9ZTrlUvIriA=",
+   "pom": "sha256-K2lVoWZQfbOAVQK84ifbJ4+s37ynyqM6cThHhw4B8oI="
   },
-  "org/springframework#spring-expression/6.2.3": {
-   "jar": "sha256-6QHia6qg4zPOLMTynZENYwwfemxsuZrHo8QRpQa1t4A=",
-   "module": "sha256-nf0phyL0WOlTbwmnspsHo080ysZLMIAQTJ5Bhh/H0yw=",
-   "pom": "sha256-pw0SUlcJwndW3sDGe8RVir0Lx1JwTUtdS7xA1vYMDZ4="
+  "org/springframework#spring-expression/6.2.5": {
+   "jar": "sha256-7HbEHU5Fd5tIrhACAyKzLssuL08tkwsNk4RKREkNdsU=",
+   "module": "sha256-TE8PHZ7MMmFpCaLKjP5X7wl7KWospGVbaSvca7jiWqQ=",
+   "pom": "sha256-XEmjLJcqg+VTBOnDV+EWgF6yFkavvHoXSEAgRXPLpmM="
   },
   "org/springframework#spring-framework-bom/5.3.25": {
    "module": "sha256-bPPIDzsrxVO0LptyC/9x/bBxUmy4kMVwkz2deAd2JQ4=",
@@ -2129,199 +2178,203 @@
    "module": "sha256-8KnavGjttkVgoh3q0GDDB1D8qckDYQYgonMZs4oewCA=",
    "pom": "sha256-c9YvN2lzSpSUY+hXhSoVS6qroJ0Mdm40QQZs/q46fsQ="
   },
-  "org/springframework#spring-framework-bom/6.2.3": {
-   "module": "sha256-jGhP2oDvHnxxmqfkMwEeMv4VMZvLItJ03rzEbqOSvig=",
-   "pom": "sha256-Zw6Er/sjG18ww+cCrlQiLyHHIy8wxUAbOl+AGv8GFo4="
-  },
-  "org/springframework#spring-jcl/6.2.3": {
-   "jar": "sha256-jGXsXtZIlmpHDmtIsny+v18fQSvUayQ+ARHF1dlu/oY=",
-   "module": "sha256-PxqK+qC2Yi3g2S/4zTFpBoB1CGXpSJSu7DCf7kmqDEs=",
-   "pom": "sha256-BSEm2SxKXGAHZjYcxATm4AR7V6VjfQKI0CTvb5IAPn8="
-  },
-  "org/springframework#spring-jdbc/6.2.3": {
-   "jar": "sha256-cM1y3vgW8p0Qui6ICKVS9D4TIYUKLvV5O3mQHnStw8w=",
-   "module": "sha256-k+Y/mIrnZX1pO7X4ltvXnwa/JtvvzHzfGsAr2XLZPOw=",
-   "pom": "sha256-dQRppvGVOmPIhGHw2n//jhEgDoKsYy2H84srrSeNfTM="
-  },
-  "org/springframework#spring-orm/6.2.3": {
-   "jar": "sha256-VvEQqzpSODIktEOqCZbfcSgh3cwFRFQGVuvaQLJyJSE=",
-   "module": "sha256-e33Zj/sPHn6k9lwXJ+101v4EP1HdFqwUq/hLNz4fuUQ=",
-   "pom": "sha256-rzzkiCAaTkm4YiCHkxB+rbKdrSTTthlb1Ps4OQi4fGM="
-  },
-  "org/springframework#spring-test/6.2.3": {
-   "jar": "sha256-NJ6qfY1JajtoSQzMci8Ey9cRzkMIMAxZIqE7sgdGm8Y=",
-   "module": "sha256-GMxC2lXQt+498HpBmHjhPSIiT558nyrkqi+BSM3p7ZU=",
-   "pom": "sha256-vlg4/nRULaOZETV8Sfnx+TZ66weVDOeIeUP8ZoKG/4E="
-  },
-  "org/springframework#spring-tx/6.2.3": {
-   "jar": "sha256-7ThK4V3aMGD/jf54jtPtrDVOOqVY7lr+drt5nrTBYNs=",
-   "module": "sha256-KNcWUlaIIUe/TIL0nRmDO2BtlqXk4hdS8tlFHgGpthc=",
-   "pom": "sha256-O4SjuqAyYKv0uA1ev/9q2mp8U/IBkEOsfmVy6bP7UHo="
-  },
-  "org/springframework#spring-web/6.2.3": {
-   "jar": "sha256-dz8cpN0moeu/zWog4+tSdF6q1wXisDF3NOoG2Jea/yA=",
-   "module": "sha256-0rxhKFwJudN4ET6LkFxJlMFDYOlWrIdTLdVuGSbGYYg=",
-   "pom": "sha256-jzK2ZmCmSCtaA4t1D5lnRk4Zu7+hZbOp5MKi5A80upQ="
-  },
-  "org/springframework#spring-webmvc/6.2.3": {
-   "jar": "sha256-ei5JzIkShsFNmVoMX/ocr7S1Xuv6HPo3M88SAU/dnwA=",
-   "module": "sha256-D4DegT3bAFeB4P4fIyC/2GwxEnk+GWFVLOgg9s+E9U4=",
-   "pom": "sha256-JRI2/pHBk9hEnmJMBz+mfuRtoru/rnXqx+NzEEp9AvM="
+  "org/springframework#spring-framework-bom/6.2.4": {
+   "module": "sha256-AsGZBljD+XSn/kaO10kF5mAnMW2xP0LfAtkPvLd6Qbg=",
+   "pom": "sha256-4FloFPbXFJP9SFVPOqTQ5XG0SWOWs61IfsLljw7saUA="
+  },
+  "org/springframework#spring-framework-bom/6.2.5": {
+   "module": "sha256-cGjuMW7K/Caddl57c+LX/cK2kvwtPMeB2uiPspDF2OY=",
+   "pom": "sha256-fyh8p+xN0cZuM13PyktIXJILcYVK2VTadN7UInPyW2s="
+  },
+  "org/springframework#spring-jcl/6.2.5": {
+   "jar": "sha256-T5ORX6sQwU3zuQBUz9XRwBop3vWbbiXA8z2erE/+wHk=",
+   "module": "sha256-XmoAS9bTzk9i7in2ByXOmGmn9q3uqHiA6oGj/CPCPRI=",
+   "pom": "sha256-8t98qvowo7Ku34ViqGh0RsJUMviNNvGwt3+keA7nxr0="
+  },
+  "org/springframework#spring-jdbc/6.2.5": {
+   "jar": "sha256-ImiwovsId/R2d/bqZ/KD2XK5WR9M0o1jcZo9+6vNCi0=",
+   "module": "sha256-K4G/JP/SmxlnnDJ8o+A5YpO6eHzYcmrDINxH/hkuqSY=",
+   "pom": "sha256-7sBqbI/Klbvud5iWqhquoDj5UbLHCBw3X2BiCh5YksM="
+  },
+  "org/springframework#spring-orm/6.2.5": {
+   "jar": "sha256-CMVMIusCIhhOBvvq1qjCBwmpsflNYYJYJF/gHvtgJEs=",
+   "module": "sha256-brvzlRbCRfEqMBqxIdPYhbxwRsrhwqRGM2jdUclxeQI=",
+   "pom": "sha256-6u3ZSb3Fmcz0Pl51Ud4YQtL1zy4ioHKLmYpqkVf8f74="
+  },
+  "org/springframework#spring-test/6.2.5": {
+   "jar": "sha256-VYVYYpbPl3jY0CeXG1KXRlYeDZspU9AJVrJ6H1sfDX4=",
+   "module": "sha256-K0bkH/tj15DGnUfq/EX/SPa+nQIuyTHIHJJP18bB7uM=",
+   "pom": "sha256-8VFyp2/mWduThqY9IJaa/zeeYpjtx/IC/DaJ+Np8paU="
+  },
+  "org/springframework#spring-tx/6.2.5": {
+   "jar": "sha256-oPxPJ14Ezxsx3ei1NI4Q7QM3LNc0xuPRTghjJjeUqeA=",
+   "module": "sha256-EgVuBdYr9YBe8u2K1iMDs+92xorwqGYpju0nvmZH7+A=",
+   "pom": "sha256-QIUxUoXgMOOw/bQaghZnhxxwyZiOaP1BrUre6nt16uA="
+  },
+  "org/springframework#spring-web/6.2.5": {
+   "jar": "sha256-hfDBrK8DOl96vcrzSPHdLOvh93aH7nfwXoy2a/vG/s8=",
+   "module": "sha256-yEX4BsUU3Z2Kjc1bq0+1fTi6IaAB7m1vfjDwsszJ7Zo=",
+   "pom": "sha256-QJ3SB/YroB93ofMB8PpbendWZU2lcrXpPXw4qoqDIik="
+  },
+  "org/springframework#spring-webmvc/6.2.5": {
+   "jar": "sha256-uNKBrt8enL9zuyxs9y0+r4Efkpiy3FAX6cQLPLkoS0Y=",
+   "module": "sha256-pvMa5KRyE+iNlZnYvLdMYL9oAvbXurMsbi74oXJmHCA=",
+   "pom": "sha256-32UTRYMZFI7c/ZkZiXoc0l7EUD/XcRTqe3ac3QEf0nU="
   },
   "org/springframework/amqp#spring-amqp-bom/3.0.6": {
    "pom": "sha256-sch8n8omH3LZPz+tDWBfn6FQECv1fU6eT9Ga0ltYvB4="
   },
-  "org/springframework/amqp#spring-amqp-bom/3.2.3": {
-   "module": "sha256-9eSGj7HQVpOpf4+6OVkrLfMKbLQysTCX8BCXf6ZBAdE=",
-   "pom": "sha256-tRG87VNspJqsdf6UkHNXCG83RhBNu/xBv5ZHWePLD9w="
+  "org/springframework/amqp#spring-amqp-bom/3.2.4": {
+   "module": "sha256-6GajudWTyzW9is6za3K6oNenSrtg/izG5fkN0nqmgGs=",
+   "pom": "sha256-16+mzir5n+3pJ+EyyGq3N9gTZKDwyzHF3sAFLx6UsKI="
   },
   "org/springframework/batch#spring-batch-bom/5.0.2": {
    "pom": "sha256-aDpeNRsQ0aR8gkN/CtTnhmTUICWhpXBtaPpDhCHt1uw="
   },
-  "org/springframework/batch#spring-batch-bom/5.2.1": {
-   "pom": "sha256-lQOF8+SgFyJyld6ACk14EiJtOhdEe8tCXSAUrcOTl/g="
+  "org/springframework/batch#spring-batch-bom/5.2.2": {
+   "pom": "sha256-SJs2UNjohLCPgk5pY7T9M/GIrgTewdAIIP4Ap939nsE="
   },
-  "org/springframework/boot#spring-boot-actuator-autoconfigure/3.4.3": {
-   "jar": "sha256-779BRL0hktvf7XBEZfJ2aqoJcjGYiFkeuSsGZraHYlo=",
-   "module": "sha256-XfsMhg8KiWNguoBCoH479QA/mGBgK8vNSoZfcwAJ7zY=",
-   "pom": "sha256-WOOd7mQObDWgwSRp8fUXfLxf7d28MtemFuVEq2JUJ74="
+  "org/springframework/boot#spring-boot-actuator-autoconfigure/3.4.4": {
+   "jar": "sha256-vtL6GJeJuV1RHOGDjf+cBBo0yT2sb5A8OoaVnbAzt6w=",
+   "module": "sha256-/cS/xtYp8OhC0TTdpxBeo+A0pzCGtDMdbWTQl6DBJIY=",
+   "pom": "sha256-KWiDSGfOQEdgqdAFG2kdJhgr8qDzmntixSy5E1bQ15Y="
   },
-  "org/springframework/boot#spring-boot-actuator/3.4.3": {
-   "jar": "sha256-VJOhr9BtiVAB6d6ME6Ui33CSYUWkJHNOIKMEI6+/mXc=",
-   "module": "sha256-SpeVwjti57YszLEAM/pC2BWDnH+lyvffKtQ+EOBaZoM=",
-   "pom": "sha256-pSlmhtJ9MMRPGKmR8I35EdTaVVdfNGrVeSM3oFqcJX4="
+  "org/springframework/boot#spring-boot-actuator/3.4.4": {
+   "jar": "sha256-lMHGya+W1NLKSvVbgMd4uXUPzGOjeIk/WHMSKzucDfw=",
+   "module": "sha256-Zj8ORbOC7Bem+WXDUoaiwZ4DPhWrTXCqdyCtsrzpbV8=",
+   "pom": "sha256-mQ3SrTASowMCG0NkWxC+1yg/nSO8J8AsMgyopr+psaw="
   },
-  "org/springframework/boot#spring-boot-autoconfigure/3.4.3": {
-   "jar": "sha256-F/vUV0fyav9SO05IkZjOW8K0kN5Fm2YSUm+7y983N0c=",
-   "module": "sha256-YqvS8kI9ojpn90Qle/62as/0MsTfwZaM18u8rZc8MYs=",
-   "pom": "sha256-Aw+107YhiUomkNk0dLk1YM8ijLECjBxmfXA/f4MKhtE="
+  "org/springframework/boot#spring-boot-autoconfigure/3.4.4": {
+   "jar": "sha256-BKO098Tgqzn7i03XeiCS7VwDaWETPSeAYK8URV3FXTk=",
+   "module": "sha256-IcDgeQGfH0VlygVqmP8m+abKJ2BqHV1u6ky6IlU/d20=",
+   "pom": "sha256-AdJdJ6o3eAfpMWPgjZcIQKwN9gBDTUgwb78pbrVWLf4="
   },
   "org/springframework/boot#spring-boot-dependencies/3.1.2": {
    "pom": "sha256-DIaB6QfO2iWOWU6lt8/aByuKxHDamKrAGEqO62lQV9o="
   },
-  "org/springframework/boot#spring-boot-dependencies/3.4.3": {
-   "pom": "sha256-EwzZoLGErLnXfpcHo0AvVhwmhrd3olNcqIf+VrMAMqA="
-  },
-  "org/springframework/boot#spring-boot-devtools/3.4.3": {
-   "jar": "sha256-uL1vjudEi2TM3P1N1JsJp3nEqdT9MjU3Zmwcos1X7As=",
-   "module": "sha256-fAijzkbz04ZpdS8uexmBLwW0ytVGdXmnuptPFHnqjzo=",
-   "pom": "sha256-jb3XksKStLGNT8IVjNJj/yTlFl1IDU+hL18bY9K18E0="
-  },
-  "org/springframework/boot#spring-boot-starter-actuator/3.4.3": {
-   "jar": "sha256-zIa5c9J9P3m4xR4wGvdb14uNDvqJz+K/TRqi+b4gQuk=",
-   "module": "sha256-wMSmwTKgvJPURscC9apTfnv1xG1E3FXOGXKfqo8nOzk=",
-   "pom": "sha256-t7zmB93aqDAwaDqQE6XItoxzcBQVFquw4wGUbSWakDg="
-  },
-  "org/springframework/boot#spring-boot-starter-data-jpa/3.4.3": {
-   "jar": "sha256-YEAipoj2eHrdrPQXgHT2fHDpX0FCrXdzT957QTjw+KM=",
-   "module": "sha256-JC+Q0SkCWjuhxswscQXe6m5oVgVSbR/1NpmvQHZnjPo=",
-   "pom": "sha256-sIcbkCFwi5EUkp7KnwpwObueboZ1OWmQQJuhu1y54Oo="
-  },
-  "org/springframework/boot#spring-boot-starter-jdbc/3.4.3": {
-   "jar": "sha256-pkioQnt5Zt/rGs2fEyqPuxLwT2vBGSm0/8fsOsfZVC8=",
-   "module": "sha256-Oyge+t4WZjdaJUdlldkYAyy1eN55rohSR9ddtaLTgu8=",
-   "pom": "sha256-9nhimCgGKw82aPSiQraB1Aee5vM4Mt8a3BBDA1MlxF8="
-  },
-  "org/springframework/boot#spring-boot-starter-jetty/3.4.3": {
-   "jar": "sha256-xfTwqqH9CBUc4lSHKc7jMYGI99Ku3mEao9yobYsG6GU=",
-   "module": "sha256-CptRu25KA+bkzpJjON1hHWL69spJ8X3eM1IoLYqxpP0=",
-   "pom": "sha256-M/lRilpLBQebjWuWYXSsH1OpfhcPGXadi9j24P59Xn8="
-  },
-  "org/springframework/boot#spring-boot-starter-json/3.4.3": {
-   "jar": "sha256-A/uEve/+cIdbJnp/mYQL/VcjQRPvlqjbrM4pXCP5lO8=",
-   "module": "sha256-h3gZa3wmkiDcUKthq1xRyTK5vEnLVBXKP/+XglP82tE=",
-   "pom": "sha256-k0pjQWlNz9EntXsqQ1+CHFzhnm0jolvKucnOW+51Z/o="
-  },
-  "org/springframework/boot#spring-boot-starter-logging/3.4.3": {
-   "jar": "sha256-xl3ww6bdHMmS+b7SzPLgh7cr4KtQMdUIXkB51lPeTVI=",
-   "module": "sha256-9n2snuAUiNQceB9z3M2AF+57/EycZ3bq7z6raTebe20=",
-   "pom": "sha256-WTGytzxUdEMPEMi1woSbTXyMBbuXRSOft7ju3Y12Prc="
-  },
-  "org/springframework/boot#spring-boot-starter-oauth2-client/3.4.3": {
-   "jar": "sha256-VfFS+hujHUuZdljexDMlJ26q12+s7o68Nljkrz45wq0=",
-   "module": "sha256-e2B8EnIDU2lilRC3wSs73V4Vq9TQisoHj57YPrDinrM=",
-   "pom": "sha256-+EDFSardW03f9CgxXMNI9RdFBMPUTtiqcQk8vXKvmAw="
+  "org/springframework/boot#spring-boot-dependencies/3.4.4": {
+   "pom": "sha256-6ptKw3zUDVMf33fO3yIIrSrmhN5FQ4kfDDJyCYFp4Bo="
+  },
+  "org/springframework/boot#spring-boot-devtools/3.4.4": {
+   "jar": "sha256-o73D3co6U8KwF5c3bqvbcYrT+5qzAboEI9OG/5X8ARU=",
+   "module": "sha256-+w/feE+rwolwt/jHnNN66tVSqAbqzKps/cqcZZlL3ro=",
+   "pom": "sha256-Q+9kcSYqi1KE64ZYMAslgujy6bVO+J37LeIUdGmvWnQ="
+  },
+  "org/springframework/boot#spring-boot-starter-actuator/3.4.4": {
+   "jar": "sha256-c4501nr76yKerWHT4jNHfum0XwB3iQeaWv1/g5ukF88=",
+   "module": "sha256-hCSxu+We4S+wKH8fohf4CYYXS8Fj84SzyCDMc/XwGq0=",
+   "pom": "sha256-myBG2TnIK/cH2rpzNkY1OW2mPnc5X4nlxEpzeWD+MsI="
+  },
+  "org/springframework/boot#spring-boot-starter-data-jpa/3.4.4": {
+   "jar": "sha256-skBAVJ48JRWWGJTeUaL9Kqw//DGSmDDnDkNAvpv2Tbw=",
+   "module": "sha256-H/DOoNICiZXVNUcAjougxyTr/WUK1omOfFaoXnR5TyE=",
+   "pom": "sha256-OOG9qSGt+LtW8TVAknHeoaQQCG5izZx6QyFefAVKW/E="
+  },
+  "org/springframework/boot#spring-boot-starter-jdbc/3.4.4": {
+   "jar": "sha256-Fwq7oCy0t9W72pZYctVNWH7B+nzQSUM3umopRAt0Tlg=",
+   "module": "sha256-KwQs8INnguLfp81ejxhYSN/4B6YlKpMn+Y3nDecfDi4=",
+   "pom": "sha256-NP45Tc7DfcNS22b/m9hu3n1zyyzKOprB7umwWJpKCJs="
+  },
+  "org/springframework/boot#spring-boot-starter-jetty/3.4.4": {
+   "jar": "sha256-iZahtQOPlQUlFf4zDmdpwPS95N6LhNSzpAOXcv8TT6I=",
+   "module": "sha256-hIf1ZE7PjN+OuT6vsJ66eqy71qLZFpxb/VFK4GHRBrc=",
+   "pom": "sha256-XZqnFLOmdOrZ+a9Kyv12/soP0r3bjsEfyMswA3Cl/BM="
+  },
+  "org/springframework/boot#spring-boot-starter-json/3.4.4": {
+   "jar": "sha256-yS3db30QmlFzkaWcDZ1PAlbVxbqNtdGvRxDgyhf98sI=",
+   "module": "sha256-Zuu/iZ4e4fy0k8FPBuUvlri8ukkyvegnCcXuSpupR/g=",
+   "pom": "sha256-FtGm0ENM4DCz0BmII1NlzhBrOTCgt6bOhckzZcL68Tk="
+  },
+  "org/springframework/boot#spring-boot-starter-logging/3.4.4": {
+   "jar": "sha256-H80SNqOLXuvDV1J8BYBwZpJyt7YMg5T4h9uIK0tHokA=",
+   "module": "sha256-nppuvQXs+pb6EM8UamLBDQxUP6mvwC3ii7VAwp6prj0=",
+   "pom": "sha256-4GxccC+sEHw2beJEAQEwyGogewHcLXnNi0b96ngYIok="
+  },
+  "org/springframework/boot#spring-boot-starter-oauth2-client/3.4.4": {
+   "jar": "sha256-vCtxAsJkixgBiBPA/5p24DyIUTv+u/fgvQeHfgpn6Ik=",
+   "module": "sha256-BGYau4OFMgpJTF2H8vyw79qWCXfyAeYE3/KBKzu37mU=",
+   "pom": "sha256-0h5c9iowmm0mkIlbRTh8gEAxBOGaIXDRSWhMWQy4hPg="
   },
   "org/springframework/boot#spring-boot-starter-parent/3.1.2": {
    "pom": "sha256-TB9NCfr9cgJEhZCDvfx7VytHF22Bil965q1m0ZOODO4="
   },
-  "org/springframework/boot#spring-boot-starter-security/3.4.3": {
-   "jar": "sha256-jA4Rik0gVX02V6x4R2jwWRN07E2W9eIWCJQiS/4r2KY=",
-   "module": "sha256-y6iIFbbOCKQOn6T/+8vER/dRCYVKGjzMeiLOXHl4FlI=",
-   "pom": "sha256-nzJbiep1ND5afKIrjKr7Co8KUuwlKyrUbGmCux8nwpQ="
-  },
-  "org/springframework/boot#spring-boot-starter-test/3.4.3": {
-   "jar": "sha256-F3xoASxNaUbPg/6AeTR7r9VHGfsw5HzzwgFBXsIog3s=",
-   "module": "sha256-XBwaDTnUR5tWq2cFoBzDiQzaYnrKuHWiOu71tCggSGk=",
-   "pom": "sha256-oY8jYvnn6mCrrgQ0b4dU60ZaaVMg/Uf1GD0yaqcmwwU="
-  },
-  "org/springframework/boot#spring-boot-starter-thymeleaf/3.4.3": {
-   "jar": "sha256-lMxGBKihVKZinwmmMHipWJh3oCusQrvhPznBgAIxdhw=",
-   "module": "sha256-qwzxFW5bIeZ0K1ebySgGOAydAegxpWXHxbb5WCIu69o=",
-   "pom": "sha256-sNb9RVc0CU07Rp5Xubi9MLB16s8PTGbX/dFcqhznSCw="
-  },
-  "org/springframework/boot#spring-boot-starter-tomcat/3.4.3": {
-   "module": "sha256-aTHJpE4/Q9DwDTnZSmBfyrtWuxF5AgqiaAQT1Ni5M5U=",
-   "pom": "sha256-tvp16RbAM51BYqPExKYqB1HuvIz+YYF85Zm44AOpdRI="
-  },
-  "org/springframework/boot#spring-boot-starter-web/3.4.3": {
-   "jar": "sha256-raJMFSbJog2P26tdTzvE13lJWjF8/zp9eJ+ofjNihoU=",
-   "module": "sha256-rzMsCpbLc0WNInWghBJZDDz5j3XneNzWiNc11+fDP1o=",
-   "pom": "sha256-g8FkECxnf+APWFSflfMPE8oINVqQXHY77sPoJehfiIY="
-  },
-  "org/springframework/boot#spring-boot-starter/3.4.3": {
-   "jar": "sha256-c7SFJciK+2H2ZF143luwx7NmrCAWV9NvgUdYwVkbeT8=",
-   "module": "sha256-gfghsIQaMRdz574z7EtljzMLQSnBGIVi3LkPBUJmXzw=",
-   "pom": "sha256-Vbe/CCnxy1uCRgG1/s28NbXRoTg9b0PL9sOdfBg6mok="
-  },
-  "org/springframework/boot#spring-boot-test-autoconfigure/3.4.3": {
-   "jar": "sha256-p3IWX/JGiqN73NimbnWwQQEVzC0NFC0FV5Nch4rL9rg=",
-   "module": "sha256-VycMQkAMiJ4z6m+TZYVqj3hNekCS5zMAswCqz5lTsY0=",
-   "pom": "sha256-+DhcWbROFGHtwvZkChXkxVYK/q/G8CtV0QzqxeBqqg4="
-  },
-  "org/springframework/boot#spring-boot-test/3.4.3": {
-   "jar": "sha256-c7lhTT8oKyxe7gVq/8rSQcmqYqLdeG+CR5cOhTKlrlA=",
-   "module": "sha256-Q26UnuWF/tHj+SsYF7l3GbJvtWQCamMOVlW8/lJAxtw=",
-   "pom": "sha256-kXNsfxk7e30iMnc4cMJC02xrAtw6YQSQe1cksVCxw3U="
-  },
-  "org/springframework/boot#spring-boot/3.4.3": {
-   "jar": "sha256-QYpq/Skgr+YvxcCcxGtIWnpv3QnhZ/Cu1aI0eAnrVgw=",
-   "module": "sha256-o67EOT2xuuPgcKoJU+zy4ImgDKq7XNvuwn/oGJ+WkOs=",
-   "pom": "sha256-LaJ6GNBSueVA4rwdA6oKU5xHT88M5mmjPPStM/IzMMI="
+  "org/springframework/boot#spring-boot-starter-security/3.4.4": {
+   "jar": "sha256-eWRSwgqaC0btch1vMv012vhAdOjjRc7IMYrRIX0I5/E=",
+   "module": "sha256-CC3hd2cjAqqwSgqbeIue3kmFYlETplmC7jJBaEtcVzk=",
+   "pom": "sha256-w9zMpiZeWDAbC07uiSG/IM49etts8svVlA8Zs4k02MQ="
+  },
+  "org/springframework/boot#spring-boot-starter-test/3.4.4": {
+   "jar": "sha256-7z4g9cxwRspOefXHVv9qKz0QSs1D+s8+fP7+x6FejAg=",
+   "module": "sha256-WWkQeS6C2rHBnOT9iAzbIt74WZQGYSxNAYKHyMDf5sk=",
+   "pom": "sha256-Mh7cErHbGEV2excLV1Oj/iOl+Ld9HS89vagkAO4omis="
+  },
+  "org/springframework/boot#spring-boot-starter-thymeleaf/3.4.4": {
+   "jar": "sha256-y2zT/kOStQv1jsisILEDu/FaP8wf2kiR+ymOJpuowe4=",
+   "module": "sha256-MUOlQxu7uudG4qOEeB+gWO2/UJpEpwswkWB4ax719pk=",
+   "pom": "sha256-viYp+eY8MexI2bzbqgP/mDwKKejLk4U94jNgKjwKaik="
+  },
+  "org/springframework/boot#spring-boot-starter-tomcat/3.4.4": {
+   "module": "sha256-MoqFXUkkPdJtdm8llVGWcs8tLm1AErxMqL4ztw2qYho=",
+   "pom": "sha256-i+/NL8lM5FoAgBio/O8HCaJ3IOQdQEnj2iv8cTM/iO4="
+  },
+  "org/springframework/boot#spring-boot-starter-web/3.4.4": {
+   "jar": "sha256-xii40NfIMMfqO8EllQ4RMyt843eevW1lXxg+RW/+RIE=",
+   "module": "sha256-brhwwPlZ2AOxm09SSvEMqazIlKbl804kkVL52DGQI/M=",
+   "pom": "sha256-kNNNh039JtkHpq7L6ohn6aCmEaqXjTlaij9W1GKzVDg="
+  },
+  "org/springframework/boot#spring-boot-starter/3.4.4": {
+   "jar": "sha256-L83AA3/RwKzrtLHvcAgYyX2EV/q8bVvrw4ePWEwccn8=",
+   "module": "sha256-6+eaKOIivSRmYBaa5xJmstSO3hYfdvpHKxvI+bjBey0=",
+   "pom": "sha256-MZ6iobSR8Tk8UQZVmfLjZ1HK+0+QD7MaveDHaLw7p4s="
+  },
+  "org/springframework/boot#spring-boot-test-autoconfigure/3.4.4": {
+   "jar": "sha256-iWJsqo7ffUfeWotpiMILiav01zoEZA1A+6OtlEOZETo=",
+   "module": "sha256-TYIZZ+u5QVZO9cyXgnb/bGQIFi67EsENhGNx4ewFbBE=",
+   "pom": "sha256-G4xBG/jarW2I41axYCf9kx59t/PD8gmSwr/Z2IDjeSU="
+  },
+  "org/springframework/boot#spring-boot-test/3.4.4": {
+   "jar": "sha256-vGlYSIYAXFYH2JEg+6N1C8aJOWwSWGtrkX4hvVu5KxU=",
+   "module": "sha256-SZekaJmYRLS7D4twxt5Pqz/6fRznI8Jz26D94PDUiYY=",
+   "pom": "sha256-/ivGB4/3vjc3xCBFFl0i8bDZ8p8ksiA2df6aZyE64ds="
+  },
+  "org/springframework/boot#spring-boot/3.4.4": {
+   "jar": "sha256-8TTULRnB9wdAjizmrOjViHqefD5Qo1GnWtqAr7vW7K8=",
+   "module": "sha256-lGUna66QcisNzKFdPXIvC86w5UBRYMoTriVyjzoPX3s=",
+   "pom": "sha256-89A19FDWaGe58oqGQzMhiMzioFWXnb0ACASiQ3ySCfs="
   },
   "org/springframework/data#spring-data-bom/2023.0.2": {
    "pom": "sha256-r5JYFO1beGWJH9CGEGBVcLS7hFCi9Rv55bhjXNNoHgQ="
   },
-  "org/springframework/data#spring-data-bom/2024.1.3": {
-   "pom": "sha256-jVIbBkHCz1WpZKiCyUtmQpRxOOhldjBsBY+jije5Smo="
+  "org/springframework/data#spring-data-bom/2024.1.4": {
+   "pom": "sha256-sBmDPBXeOQFuZm5MHIyqQfHmbEAv2Op0k8e+e6PPuT8="
   },
-  "org/springframework/data#spring-data-commons/3.4.3": {
-   "jar": "sha256-bo3k4YhQPn1iR+EPsHeeIwYZMEqneqqHD6XtnJzeRgw=",
-   "pom": "sha256-zAZASufV1Depo4Glva0SnUKhFPOsvdxRoFLEQl50JeM="
+  "org/springframework/data#spring-data-commons/3.4.4": {
+   "jar": "sha256-Nreu2b8d4YCABFQyc69Zw1VtCxXDG8PJFPdq/8thSGY=",
+   "pom": "sha256-6u3bs8j7PFfLa29rvLNb3zFX3pQzGN/JaX1E1698XGM="
   },
-  "org/springframework/data#spring-data-jpa-parent/3.4.3": {
-   "pom": "sha256-RL6rGLGNlTUI39ExT1C+tAv44zQvcR+h4nMHv/objHc="
+  "org/springframework/data#spring-data-jpa-parent/3.4.4": {
+   "pom": "sha256-5ENpbkQx2iLDRLqqnOOQxmAwJWwFmNUDDGFYrFvxni4="
   },
-  "org/springframework/data#spring-data-jpa/3.4.3": {
-   "jar": "sha256-vMERcu3I8b81JuiENhIF64r0G701DoilcxRfUDb5MPk=",
-   "pom": "sha256-CdId6Nf+SaKm4O3pep7TAU2cLja1ukllGiA8uHApGKI="
+  "org/springframework/data#spring-data-jpa/3.4.4": {
+   "jar": "sha256-FOHxgWUopL6VWYGQKuWSPWK5dOnW81Tn4l7KP3dLA9g=",
+   "pom": "sha256-4WoQ3RojDP8LCtbwOSDLuUM8hVN7jCujJhnTJcoMmIA="
   },
-  "org/springframework/data/build#spring-data-build/3.4.3": {
-   "pom": "sha256-ojJb5SAowdM/DsJ5rKpbaxvKby7S5c+2GvLqGQVyEpM="
+  "org/springframework/data/build#spring-data-build/3.4.4": {
+   "pom": "sha256-FpQ4zLn6cUyRWbPcR0LZN4xNJ9r6HBO/mH0K9mFCHrw="
   },
-  "org/springframework/data/build#spring-data-parent/3.4.3": {
-   "pom": "sha256-Ulh3zIcXyWH04IAmytx0mg68jqXonHR59UYebnMLHjs="
+  "org/springframework/data/build#spring-data-parent/3.4.4": {
+   "pom": "sha256-xNKwHEdypqLrMSWbOcpccmVZgMUgv/3Wq6+W185MhfI="
   },
   "org/springframework/integration#spring-integration-bom/6.1.2": {
    "pom": "sha256-0mxOaZYUSD15O82BeZxUTtpYlXYrSzGXFX7tAo7GL+c="
   },
-  "org/springframework/integration#spring-integration-bom/6.4.2": {
-   "module": "sha256-9d6pRUNT+kUOFie5X/9BAbXUuD0uE5UjISLVQO+QRJ8=",
-   "pom": "sha256-LqskSezM/plnbIrxlmoD60DNGcYq79eX7oX40fOw7Ok="
+  "org/springframework/integration#spring-integration-bom/6.4.3": {
+   "module": "sha256-eKT7QrIcbMErc1cvlWR2qYvYJztf8WLl9vsxt6qUolk=",
+   "pom": "sha256-CAzdoKJKOILsGygPsvoGw7Ck8ibqJxMOsJih3jWnoJg="
   },
-  "org/springframework/pulsar#spring-pulsar-bom/1.2.3": {
-   "module": "sha256-kKJY0Et+aALU62ipbovDfNkgjj2fD36BllPk5RM8qDo=",
-   "pom": "sha256-XQHgYZtimzI6V89ByehHv/dxTxVCih54PdZhgQfU0a8="
+  "org/springframework/pulsar#spring-pulsar-bom/1.2.4": {
+   "module": "sha256-11oIRNX4om9A6ZagK+qeCifczpf5AovyGGK3+3UIWJU=",
+   "pom": "sha256-eANokQLSMKDWAyyRQn8t7BGfa3abYbIWLhG3XkwOV/Q="
   },
   "org/springframework/restdocs#spring-restdocs-bom/3.0.0": {
    "pom": "sha256-/8nEe+Wo60iO3pJozgiaeZyT6JT7G9P5QPYsRnpmEyM="
@@ -2337,49 +2390,49 @@
    "module": "sha256-HMJ40imEfP7hLpBd9w5W5W4eo2m+LKd3S/u60EtbMos=",
    "pom": "sha256-P0nGqe8bTNCnKRAzAyshnLkmzIPX3KlutclyzSQnI44="
   },
-  "org/springframework/security#spring-security-bom/6.4.3": {
-   "module": "sha256-TIpHk0q+SGYF9ZOhrFp1qylQ9kQMSvzffNBjzcyJzPI=",
-   "pom": "sha256-VvjOf8pjVlnMUHikZGh8zrwY5T/NX008rJldz+xEFII="
-  },
-  "org/springframework/security#spring-security-config/6.4.3": {
-   "jar": "sha256-gH1jbFh3txFUtPvi3Wx8I4AcowO5yxjjST+fRocAZ7I=",
-   "module": "sha256-nrBNAW38U20n9yXUmT4y5znRKYdLvcBN2jKyWD0c+DI=",
-   "pom": "sha256-wT0Zv9/hLOUaqseVxcfQM0KfzgblI9Qtk4dur2MH6p0="
-  },
-  "org/springframework/security#spring-security-core/6.4.3": {
-   "jar": "sha256-X2GPUcX40ad0R/PLToyM9CABip/iVVrz8HC1hz87ELQ=",
-   "module": "sha256-kQdEWEeVZaRbGymMqQwVsZSjWmO6gq2jxfBkxct2rjQ=",
-   "pom": "sha256-XTxUZsTuHccAssoudONf1p3/j41GVTRRijKtrLfLu7U="
-  },
-  "org/springframework/security#spring-security-crypto/6.4.3": {
-   "jar": "sha256-PbETxWk6q8qHiV5VpDVaWRdJV1nHG1q7nT6FH3PJ1Bw=",
-   "module": "sha256-2zN0lhzqd0rU0usK+XWBpCNAzK20AGnhh91fuzTg+sg=",
-   "pom": "sha256-UtLMXNeYLmR4WW4FrPYGmcahli2Xyza3fr1i2WIvHNQ="
-  },
-  "org/springframework/security#spring-security-oauth2-client/6.4.3": {
-   "jar": "sha256-72uf/dH5DBqmDEsIP1EGlGViMf3Ym8V/oROC0uE1+6Q=",
-   "module": "sha256-b0X3o554wIjoqEeUuGWocwPRABf75b2q6ZBqvA/JBQ8=",
-   "pom": "sha256-vtsMg8kHeKOZh2r+OTzkevDcCHKlDMHar4HiMxw35vU="
-  },
-  "org/springframework/security#spring-security-oauth2-core/6.4.3": {
-   "jar": "sha256-x1N19G+oZ5RLWslTV1z2p8rg9h7xvhWVguTvXlFy7DA=",
-   "module": "sha256-apDWFB54kVUpvzUUYvZuuB66Z5Mp91Lt9TRGeK2XYKU=",
-   "pom": "sha256-N6qX9P4FC36hrv42ooiBSY792PhETu4ZQ74cB17my2M="
-  },
-  "org/springframework/security#spring-security-oauth2-jose/6.4.3": {
-   "jar": "sha256-WFOM7XQBe4A2WX+aNExdmcDBF7dXhbYI8/FUdl0dr4k=",
-   "module": "sha256-k+yyUDaTdOGlL09LORwBnRtLuFj5u0SZtioExMGMUJY=",
-   "pom": "sha256-Disd/Vcm2dz21vMzzydu4ue0qhy87thpw62T5Tb0R8o="
-  },
-  "org/springframework/security#spring-security-saml2-service-provider/6.4.3": {
-   "jar": "sha256-zNm5o8dcx93f4i0bgCEyd6sbMjEN7nMH7QDxBG43peQ=",
-   "module": "sha256-1YRoM+23Bzkqp3BppBgHdwedeZ3s3tjzEsq1dqFmsjI=",
-   "pom": "sha256-b3MqF4nav7mjRnu7S112vUPwHeZiX+fvw2mzca7cyXI="
-  },
-  "org/springframework/security#spring-security-web/6.4.3": {
-   "jar": "sha256-9q8n+yPpNosgSP7h+5ovnH7SWVzU1xnoQOnIV4dJx/c=",
-   "module": "sha256-vp8tr6DVp3FrseBf+PCYP4JiPpwlCaa4SxVpl85CWA4=",
-   "pom": "sha256-SjsmEhgVndo7snw2Fwatcmbg/yl8Qj6YCVJC1V46BII="
+  "org/springframework/security#spring-security-bom/6.4.4": {
+   "module": "sha256-qOtMz9NfTa56PwqReln3SCjniYenROdD0GnOVX3FTmQ=",
+   "pom": "sha256-gv5qePWLA683DDc2NN0a3USD7tw4ELhGpPlJaGl9X5o="
+  },
+  "org/springframework/security#spring-security-config/6.4.4": {
+   "jar": "sha256-8T8jZbSvQbM+QK9lcBTbdz3oWNhMdPNMmtpHHJb5wWk=",
+   "module": "sha256-A5Fel4GjWAuBxkuTNzI5Ba5HKmthZWWq6SEQd1Z25GM=",
+   "pom": "sha256-VaDxS3ukEE/lmVGCN9B+zVqxUHCFB1UYj57lX7OJ3WE="
+  },
+  "org/springframework/security#spring-security-core/6.4.4": {
+   "jar": "sha256-2ffKVZ7K3AcAVV/BbL1Mi9+77dJHT1/R8MQpvtlGZY0=",
+   "module": "sha256-kD4+6mRHlchaZc3k/BPIuow2fqJCUsaKUvkt3Qp2HQc=",
+   "pom": "sha256-8gIi/vESbaPnKf3dIFU1WtlJhl3XAbHDPM7C/7eK57I="
+  },
+  "org/springframework/security#spring-security-crypto/6.4.4": {
+   "jar": "sha256-YrNCS+Yg5FcUalGj2pqoeO6YdGZ80kmNcwhag5TTaUA=",
+   "module": "sha256-204pLvMQAIHc2TOLCcs+lKE71vqV3t/gIy9olsksvXg=",
+   "pom": "sha256-ebual+pdPEX9xHMepqxpssL//0wTwjQfWFA6S2ojsc4="
+  },
+  "org/springframework/security#spring-security-oauth2-client/6.4.4": {
+   "jar": "sha256-K71c0xh7cLOS2SgIwmbMJJDQb+mkyQodarNn+6zhELg=",
+   "module": "sha256-gwD0FCVeqGmZ5fIwxIzHG58bH4j77x1vb/zCe823YAs=",
+   "pom": "sha256-EM/PVBFACsmFaADcUIP4oaYTbOENCTZCCWzPb1vcatc="
+  },
+  "org/springframework/security#spring-security-oauth2-core/6.4.4": {
+   "jar": "sha256-cLfRUUKU8Ni16gZ4JTA7yZS/iw/DmiUEb6UWBYfoa3U=",
+   "module": "sha256-RlW0afpNdYzzIU2JUYxF5A8q9rHQTN6Eh558Xj4nzFY=",
+   "pom": "sha256-u3hbA6cUq7bMNlhcWoBdSx6xmDKIYMrECM+zcpWHreo="
+  },
+  "org/springframework/security#spring-security-oauth2-jose/6.4.4": {
+   "jar": "sha256-vGXW6EYjUj7mtTNK6uuUBPm9aUuL5eSfkfgJN2Pa+jw=",
+   "module": "sha256-HRq3Bw2lHv4sPZVGoo9hibLGuYTdpA5aD1AtdbvcN8E=",
+   "pom": "sha256-3g7o1az46wXuqbD7IvcLgDrH0aVdGERx3lcgB3m3G0U="
+  },
+  "org/springframework/security#spring-security-saml2-service-provider/6.4.4": {
+   "jar": "sha256-s0NAkF+aWL1xqAWiyk9O0zHjzPbEFlaLSzzTI5Lk0bA=",
+   "module": "sha256-9/AoBxl7+u4OrrDk5VsmgaoPowXjFulAV+22NW8QOO4=",
+   "pom": "sha256-cfS6/m2dsuoxZGq3BuIQuu7cNElJWtanmQ5jOs9O9WI="
+  },
+  "org/springframework/security#spring-security-web/6.4.4": {
+   "jar": "sha256-dwXuw0yGYH0+LIGWXSBYT6RoGbrzEao+k4He677OuaQ=",
+   "module": "sha256-9WsRnHRd70ctreao+y/RVMd1X4Etk4CQ0j60f2eJdYc=",
+   "pom": "sha256-+uhgUYPsCNRbZj6xaILBLahuLROhNisEiKuX5ZU6Z3s="
   },
   "org/springframework/session#spring-session-bom/3.1.1": {
    "module": "sha256-1pUWyPsAHxEYTRTC/WPXiiXTt3H27w40+UMFo+/cYyc=",
@@ -2394,8 +2447,8 @@
    "module": "sha256-A02zA9rMLOu/2//SCtgR4CxzfElHx9A3Ja9HLPO/jkY=",
    "pom": "sha256-3kg0+gkVeP2a5IGlrK2oqirJc1a30A30y4txM22z+IA="
   },
-  "org/springframework/ws#spring-ws-bom/4.0.11": {
-   "pom": "sha256-ebcaocK/ikSdMKx+g6qJOo0Ah5L8KUvIYCYVUvoQ7fA="
+  "org/springframework/ws#spring-ws-bom/4.0.12": {
+   "pom": "sha256-z4sPmYxvuuDkUByT8WuEXLoTqsVZNA8RF7j5K8+G6RI="
   },
   "org/springframework/ws#spring-ws-bom/4.0.5": {
    "pom": "sha256-8OjPCyFD18APnTYVoZy7cPI+Qy+B8OcCi91a0/KBo/w="
@@ -2406,8 +2459,8 @@
   "org/testcontainers#testcontainers-bom/1.20.4": {
    "pom": "sha256-oVFHwtqO3sE0AdHT5qCgG2Gea2e2bBA1ks7zpwzB7Ik="
   },
-  "org/testcontainers#testcontainers-bom/1.20.5": {
-   "pom": "sha256-TeDLRzMSJ4A2o5d2MTacmtFylGTDIUfYfJ9cMvcmbfA="
+  "org/testcontainers#testcontainers-bom/1.20.6": {
+   "pom": "sha256-OKLdmRxz50sJmGQoOqiJ2MNk1pUcrgB4l6vLe+t0APE="
   },
   "org/thymeleaf#thymeleaf-lib/3.1.3.RELEASE": {
    "pom": "sha256-+UdIWb85tid8foaXGj9qfLtu8Jos9r6/D1XO8/GUgtw="
diff --git a/pkgs/by-name/st/stirling-pdf/package.nix b/pkgs/by-name/st/stirling-pdf/package.nix
index c69f0b0e07b9..79ff7136e697 100644
--- a/pkgs/by-name/st/stirling-pdf/package.nix
+++ b/pkgs/by-name/st/stirling-pdf/package.nix
@@ -12,13 +12,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "stirling-pdf";
-  version = "0.43.1";
+  version = "0.45.0";
 
   src = fetchFromGitHub {
     owner = "Stirling-Tools";
     repo = "Stirling-PDF";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-32NGRNVlFH5bXXeS5vQqZjYlk+EqCYcQh3z0t68bkeA=";
+    hash = "sha256-F7iTdFIH1OilRj8ZETd0woxB+mqOJsMKvVwlUi3/XcE=";
   };
 
   patches = [
