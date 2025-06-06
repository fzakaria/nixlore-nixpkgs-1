From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ed-odyssey-materials-helper: 2.178 -> 2.183
Date: Fri, 06 Jun 2025 20:17:31 +0000
Message-ID: <414580.patch.33ff22a8891c@nixpkgs.nixlore.dev>
In-Reply-To: <414580@nixpkgs.nixlore.dev>
References: <414580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414580/commits/33ff22a8891c83123e4c0873f8d5f95a0ad9567d
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ed/ed-odyssey-materials-helper/deps.json  | 140 +++++++++---------
 .../ed-odyssey-materials-helper/package.nix   |  18 ++-
 .../remove-urlscheme-settings.patch           |  16 +-
 3 files changed, 96 insertions(+), 78 deletions(-)

diff --git a/pkgs/by-name/ed/ed-odyssey-materials-helper/deps.json b/pkgs/by-name/ed/ed-odyssey-materials-helper/deps.json
index 8f96bfec3d6f..060b31b6b335 100644
--- a/pkgs/by-name/ed/ed-odyssey-materials-helper/deps.json
+++ b/pkgs/by-name/ed/ed-odyssey-materials-helper/deps.json
@@ -493,10 +493,10 @@
    "module": "sha256-rwV/vBEyR6Pp/cYOWU+dh2xPW8oZy4sb2myBGP9ixpU=",
    "pom": "sha256-EeldzI+ywwumAH/f9GxW+HF2/lwwLFGEQThZEk1Tq60="
   },
-  "io/sentry#sentry/8.12.0": {
-   "jar": "sha256-LkfktB4/El/cgKUS1fUaA5DRD9haWRHR+A5im7p3AAQ=",
-   "module": "sha256-LrKRmE4DJppwx0nCTSBwZHF9Rw8ex1lAD96birtXim4=",
-   "pom": "sha256-pwlifFbJHCooUNMFXPWWFTk+TCEMcMojMEpifX9SAlg="
+  "io/sentry#sentry/8.13.2": {
+   "jar": "sha256-piES9ydnAGC1QMHijtC9GHFtvGULM0BsdCyRV99zLYA=",
+   "module": "sha256-k2Z5topa5rCDtGfdMZIBaGAhpEzfafzE/E3hReOY+OU=",
+   "pom": "sha256-GhLdbD5GXAybHZcZ6GijzxoX91rNz/H7qgMmQ4jlbD4="
   },
   "jakarta/json/bind#jakarta.json.bind-api/2.0.0": {
    "jar": "sha256-peYGtYiLQStIkHrWiLNN/k4wroGJxvJ8wEkbjzwDYoc=",
@@ -539,17 +539,23 @@
    "jar": "sha256-jklbY0Rp1k+4rPo0laBly6zIoP/1XOHjEAe+TBbcV9M=",
    "pom": "sha256-Vptpd+5GA8llwcRsMFj6bpaSkbAWDraWTdCSzYnq3ZQ="
   },
-  "net/bytebuddy#byte-buddy-agent/1.15.11": {
-   "jar": "sha256-MW0sB5XCpNTEdW8ub5NJg3x0MKw04Ed+rYdNBfXMGeU=",
-   "pom": "sha256-tfoTlvFHl7jYCIJ+d0O6il8gO0iJvjLklj1EvV7XWag="
+  "net/bytebuddy#byte-buddy-agent/1.17.5": {
+   "jar": "sha256-xbkzStguYy9q9g3yK7vbu2LO4Eh39PQ8OLoErtm9mQE=",
+   "pom": "sha256-C4NIL7Ujtb+UdKqCp8XTzhPPOlqatdY6zpVZGfbXzBQ="
   },
   "net/bytebuddy#byte-buddy-parent/1.15.11": {
    "pom": "sha256-jcUZ16PnkhEqfNhB6vvsTwDbxjPQha3SDEXwq0dspJY="
   },
+  "net/bytebuddy#byte-buddy-parent/1.17.5": {
+   "pom": "sha256-HoN1gn7n0vXkxwyzHJFn7OxgaTz2pbdzoeZv1NJnU2c="
+  },
   "net/bytebuddy#byte-buddy/1.15.11": {
-   "jar": "sha256-+giZiq4ee9roO94HEsUOhETXHA4MGWuyJHrejUrQ65A=",
    "pom": "sha256-IFuLJUGWcX6B2tZyu4aacZr8lt8pf5fYEe/+H0NlPa4="
   },
+  "net/bytebuddy#byte-buddy/1.17.5": {
+   "jar": "sha256-cVaMn4OWZ3IZ9lAmj79kk97UhO3NvfLa5hKcpb6B6Ns=",
+   "pom": "sha256-U81D27NbSORHJc1XbSAG4fcfIWh9BA94DMcKCn79QcI="
+  },
   "net/java#jvnet-parent/1": {
    "pom": "sha256-KBRAgRJo5l2eJms8yJgpfiFOBPCXQNA4bO60qJI9Y78="
   },
@@ -833,59 +839,59 @@
    "module": "sha256-qaTye+lOmbnVcBYtJGqA9obSd9XTGutUgQR89R2vRuQ=",
    "pom": "sha256-GdS3R7IEgFMltjNFUylvmGViJ3pKwcteWTpeTE9eQRU="
   },
-  "org/junit#junit-bom/5.12.2": {
-   "module": "sha256-3nCsXZGlJlbYiQptI7ngTZm5mxoEAlMN7K1xvzGyc14=",
-   "pom": "sha256-zvgP7IZFT2gGv7DfJGabXG8y4styhTnqhZ9H39ybvBc="
-  },
-  "org/junit/jupiter#junit-jupiter-api/5.12.2": {
-   "jar": "sha256-C5ynKOS82a3FfyneuVVv+e1eCLTohDuHWrpOTj4E8JI=",
-   "module": "sha256-VFfyRO3hjRFzbwfrnF8wklrrCW5Cw1m2oEqaDgOyKes=",
-   "pom": "sha256-VmKCFmSJvUCxLDUHuZXkj44CXgmgXn0W3SuY3GQs994="
-  },
-  "org/junit/jupiter#junit-jupiter-engine/5.12.2": {
-   "jar": "sha256-9XbAa4rM3pmFBjuLyAUmy5gO7CTe4LciH8jd16zmWAA=",
-   "module": "sha256-0W0wjmqiWjCz75JNnf5PiJqb/ybqvXLvMO6oH864SBU=",
-   "pom": "sha256-PHGRdFCb6dsfqBesY7eLIfH2fQaL5HHaPQR4G9RAKqM="
-  },
-  "org/junit/jupiter#junit-jupiter-params/5.12.2": {
-   "jar": "sha256-shn/qUm5CnGqO2wrYGRWuCvKCyCJt0Wcj/RhFW/1mw8=",
-   "module": "sha256-x3KP8z0SJgBzLq09DW+K3XRd4+lEFRmHE5WuiZymFHQ=",
-   "pom": "sha256-pcfvF8refV90q2IHK7xrxxy9AWgGJGvOQl/LvBEISTw="
-  },
-  "org/junit/jupiter#junit-jupiter/5.12.2": {
-   "jar": "sha256-OFSzrUNJBrgn/sR0qg2NqLVunlbV/H8uIPw/EuxL6JQ=",
-   "module": "sha256-ioIpqKD4Se/BzD/9XPlN4W6sgAYcX5M5eoXAk8nX6nA=",
-   "pom": "sha256-ka2OSkvzBCMslByQFKyRNnvroTHx21jVv+SZx5DUbxc="
-  },
-  "org/junit/platform#junit-platform-commons/1.12.2": {
-   "jar": "sha256-5oOgHoXfq+pSDAVqxgFaYWJ1bmAuxlPA2oXiM/CvvBg=",
-   "module": "sha256-ZMeQwnpztFz8b4TMtotI92SQNIZ+Fo1iJ1TUlmkrwic=",
-   "pom": "sha256-TyuKkGXJCcaJLYYi1VO2qwpwMhYkSZ47acEon1nswHc="
-  },
-  "org/junit/platform#junit-platform-engine/1.12.2": {
-   "jar": "sha256-zvDvy1vS4F4rgI04urXGVQicDDABUnN250y2BqeRHsg=",
-   "module": "sha256-+Xsxk2wRnAgtTQOM3resDmVvRR2eXX6Jg9IqJONvoQM=",
-   "pom": "sha256-lICxinlldp0Ag8LLcRBUI/UwKo8Ea7IEfm2/8J84NJA="
-  },
-  "org/junit/platform#junit-platform-launcher/1.12.2": {
-   "jar": "sha256-3M8sH6Cpd8U60JSthZv93dUk2XWUt2MHrXh95xmFdX8=",
-   "module": "sha256-UKBqBDdOMA57hhWIxdwNAhQh4Z8ToL2ymwYX/y/ehdE=",
-   "pom": "sha256-YZFFzSFdMiJTcr5iW7ooaD10FC/uGl39scZLUv6cC1E="
-  },
-  "org/junit/platform#junit-platform-runner/1.12.2": {
-   "jar": "sha256-MTM/XBn/0sM7/P1I8T0BEMpjmlUIJrGBe+8fQZq2WfE=",
-   "module": "sha256-yMQTmQhdQQPDd6llmXlAFwZ8noiqTM2LsXlZ653n7l0=",
-   "pom": "sha256-Gk/1TUcVfTfbi2KNCkTAscxJ6aFgl7vYvTB1Dwe2NRY="
-  },
-  "org/junit/platform#junit-platform-suite-api/1.12.2": {
-   "jar": "sha256-4XsgBikN4R9kRKT5i21xu719b8z8QP2F20EyEMssvI0=",
-   "module": "sha256-p4KMRJrH3eT31dZBTu6KNmSyGFFRnf+tDDYQ5e0Ljv4=",
-   "pom": "sha256-fH/9bHyEzSjxSHEDEI/FvkTi0x3RYO10RGQAQ8A3TFM="
-  },
-  "org/junit/platform#junit-platform-suite-commons/1.12.2": {
-   "jar": "sha256-6eQ+/chcjYOmEu/SmMgWRHoR3ADEbOtyDGOsOGoGUJQ=",
-   "module": "sha256-FRnxoAUNvbgdXmkFxhjv0Jq26rFJJtRFEPpiC/XwexM=",
-   "pom": "sha256-O66C06IPNjstyYWsC1JlI84F5R0Patbxf1x1JntrEVA="
+  "org/junit#junit-bom/5.13.0": {
+   "module": "sha256-v3UwQWgCi0oJde+GVIArFVrq5H5pT2iUJfTFqfHj6IU=",
+   "pom": "sha256-1I9UvAWY2rDpGg2XXH18lUZm6sT+5jlBh24/kuoeWcY="
+  },
+  "org/junit/jupiter#junit-jupiter-api/5.13.0": {
+   "jar": "sha256-OkWPQf3koW0IsswJllA5F0rt9S9cFylmIh8D6Mfmhjw=",
+   "module": "sha256-r6Pf90/eIGm/wdQpWKvWipNl0OQC72fKiJxnUspBk6I=",
+   "pom": "sha256-n1bFKqNhXP2dyFBxojV5sesgj+y02P+dtcHVsJEvDCg="
+  },
+  "org/junit/jupiter#junit-jupiter-engine/5.13.0": {
+   "jar": "sha256-2EkH1UXfg9Lb5uDFWhbpaZhhrIfRYKbB3dsxN8v1Zqw=",
+   "module": "sha256-dfaPQ2/mdKmH+Nj8EmP6FjgZ9Rh6b8OYyWOMpzImRJ8=",
+   "pom": "sha256-BqDKLVV7TSkMpA0MgGz5pzrPLtt3Y45MFzpQYge0CcU="
+  },
+  "org/junit/jupiter#junit-jupiter-params/5.13.0": {
+   "jar": "sha256-kJsSeZALcq01oH9YYvrs8btyjkQpRp4Q2ZpMNyR9jj0=",
+   "module": "sha256-w2Aknp8FUIEREzXoJnMPqKNcsLTRMxXaOPXzYCS/UeM=",
+   "pom": "sha256-hyHgtw8VyeGRvVAUhVoeduhAMcAWYpFVVTc4+kgbQn8="
+  },
+  "org/junit/jupiter#junit-jupiter/5.13.0": {
+   "jar": "sha256-XOlYyxvL2ABzxc+IOzpRxyh4TSYQLPMi6KsJRja0LSA=",
+   "module": "sha256-qBItS0qEW5BHQHFrHWLCBPa7lua+a9R0ytxTdxB8hL0=",
+   "pom": "sha256-f1ySJppCx80ZwqUMocHYlv6BRaND2h+YWxZyK3XIGfk="
+  },
+  "org/junit/platform#junit-platform-commons/1.13.0": {
+   "jar": "sha256-7EUeRa6KbEHxK8Vvay7V3XQ0nvXrhugYxszruXdTt9o=",
+   "module": "sha256-dtXLmN9DiXZ6enGLIDeag89Gx2TpjXRdsBXxRmrkY8A=",
+   "pom": "sha256-sdJELhpPoMG0h6fqiHtzS23M4dRRkDAQYqkZjRCImpY="
+  },
+  "org/junit/platform#junit-platform-engine/1.13.0": {
+   "jar": "sha256-MVuskKK9cHZ4EOMBe9sQ5pj48cT153Cmad0uEiXiyFg=",
+   "module": "sha256-oTeHAKPGZYTVrO9a51yEDOVNWZlCtY26u9qUMiccQwI=",
+   "pom": "sha256-t4y9kLww0ABjSkKWx9ugmC/u8VHfW82UPci4k+nLWDY="
+  },
+  "org/junit/platform#junit-platform-launcher/1.13.0": {
+   "jar": "sha256-Q5HKAi3bwHX66RVDabWHguP7v4LcTUobZwcsahqNpe0=",
+   "module": "sha256-IgOO6zwNunFEmk00hB1AIoVtO+8b8m47m/jUMfxt+oU=",
+   "pom": "sha256-S6F+qxcKPyP0cq1cgGL5wwI7ANlc+guEcZiUbYttr/w="
+  },
+  "org/junit/platform#junit-platform-runner/1.13.0": {
+   "jar": "sha256-jUOTQ12hLgjt/KJxvzcGmjQNmjeqGsFeid90M7qQy2E=",
+   "module": "sha256-6j3Xtrnb7glEzVQht+sO92em6A6Xe7C1YvTAn/7crxY=",
+   "pom": "sha256-IdfS8L7yFhzMql64ESyZAz0Op6BaMr15HZVliJj11h0="
+  },
+  "org/junit/platform#junit-platform-suite-api/1.13.0": {
+   "jar": "sha256-Spdk95vpE+oRKBiqCUiL4xCRaKfIkkbUDEIFriY0u6o=",
+   "module": "sha256-tdBGBmkk30HmkrCg2ZmsUVuN64e8RT0QytdUw0MUIg4=",
+   "pom": "sha256-uWkI/Z4zgIunNTY2I2crgETtcCelRDo3tJzHpX95BQk="
+  },
+  "org/junit/platform#junit-platform-suite-commons/1.13.0": {
+   "jar": "sha256-jpoSxMUmmhgszabnnhCcXvl2gRIVlb58UVhr2yPlaOk=",
+   "module": "sha256-hldpQTPZzT/OiPQPqqHYzeQVCnMvL6uQ/0nf+CES0bs=",
+   "pom": "sha256-HQLACeAoocNhIMwM67/2LSqw9l6cUCR1weQ62zi3XuQ="
   },
   "org/leadpony/justify#justify-parent/3.1.0": {
    "pom": "sha256-ckfhOlVhg4gPqnP7EeWQJ7R+fG1Ghx0sUIg3WwDbJY0="
@@ -897,17 +903,17 @@
   "org/mockito#mockito-bom/4.11.0": {
    "pom": "sha256-2FMadGyYj39o7V8YjN6pRQBq6pk+xd+eUk4NJ9YUkdo="
   },
-  "org/mockito#mockito-core/5.17.0": {
-   "jar": "sha256-3/Wa2MYbAm74bMET+U8jAesGyq+B3sMMeKlqGmVZXF4=",
-   "pom": "sha256-0BzBTnZhxjBHlApC9Qc9Sg7L4qDqXS6jQgS0zAgeFqU="
+  "org/mockito#mockito-core/5.18.0": {
+   "jar": "sha256-o9TkD3/mYBb+QsAN5ONDd310Eyr8hQGODwOsYzSmDyk=",
+   "pom": "sha256-cCZWNGCaFVU3MDM5Ht/rh5Apl0EgpxL+DZrYC6JI790="
   },
   "org/mockito#mockito-inline/5.2.0": {
    "jar": "sha256-7lLhwpmmMhhPuidKk3CZPgkUBCn15RbmxVcP1ldLKX8=",
    "pom": "sha256-cG00cOVtMaO1YwaY0Qeb79uYMUWwGE5LorhNo4eo9oQ="
   },
-  "org/mockito#mockito-junit-jupiter/5.17.0": {
-   "jar": "sha256-XFRC+KqqjwPfA+SGKg1pIF0bQfXtv31ap6JIamHeSbc=",
-   "pom": "sha256-AaXP6bnbkv1GSZ3oA2e7JtreMj/DH4cMyT8ArLwWRs0="
+  "org/mockito#mockito-junit-jupiter/5.18.0": {
+   "jar": "sha256-CIEdIIXe74Puy7vGeIXXpvbO+ZunJmgoAXCqxqSs0mU=",
+   "pom": "sha256-6pbNic+y9Ik1qjjyZVwGL/LGKkimAFgXk+/7qaa+iUY="
   },
   "org/objenesis#objenesis-parent/3.3": {
    "pom": "sha256-MFw4SqLx4cf+U6ltpBw+w1JDuX1CjSSo93mBjMEL5P8="
diff --git a/pkgs/by-name/ed/ed-odyssey-materials-helper/package.nix b/pkgs/by-name/ed/ed-odyssey-materials-helper/package.nix
index f24b30fc7263..5453b47e2f9b 100644
--- a/pkgs/by-name/ed/ed-odyssey-materials-helper/package.nix
+++ b/pkgs/by-name/ed/ed-odyssey-materials-helper/package.nix
@@ -3,7 +3,7 @@
   lib,
   fetchFromGitHub,
   gradle,
-  jdk23,
+  jdk24,
   makeWrapper,
   wrapGAppsHook3,
   libXxf86vm,
@@ -16,13 +16,13 @@
 }:
 stdenv.mkDerivation rec {
   pname = "ed-odyssey-materials-helper";
-  version = "2.178";
+  version = "2.183";
 
   src = fetchFromGitHub {
     owner = "jixxed";
     repo = "ed-odyssey-materials-helper";
     tag = version;
-    hash = "sha256-a/nrRw5FjUZBJE0CmSevGAw4LBI/A3jPAEJfg7GY5+U=";
+    hash = "sha256-nb0OdMv8G/OginivS0vlbOEC1HW12TTvIFethsIxOUU=";
   };
 
   nativeBuildInputs = [
@@ -49,6 +49,13 @@ stdenv.mkDerivation rec {
     # remove "new version available" popup
     substituteInPlace application/src/main/java/nl/jixxed/eliteodysseymaterials/FXApplication.java \
       --replace-fail 'versionPopup();' ""
+
+    # remove JDK 23 pin
+    # (the package does use preview features)
+    for f in build.gradle */build.gradle; do
+      substituteInPlace $f \
+        --replace-fail 'languageVersion = JavaLanguageVersion.of(23)' ""
+    done
   '';
 
   mitmCache = gradle.fetchDeps {
@@ -56,7 +63,10 @@ stdenv.mkDerivation rec {
     data = ./deps.json;
   };
 
-  gradleFlags = [ "-Dorg.gradle.java.home=${jdk23}" ];
+  gradleFlags = [
+    "-Dorg.gradle.java.home=${jdk24}"
+    "--stacktrace"
+  ];
 
   gradleBuildTask = "application:jpackage";
 
diff --git a/pkgs/by-name/ed/ed-odyssey-materials-helper/remove-urlscheme-settings.patch b/pkgs/by-name/ed/ed-odyssey-materials-helper/remove-urlscheme-settings.patch
index c40a6fa94ff0..b16637572997 100644
--- a/pkgs/by-name/ed/ed-odyssey-materials-helper/remove-urlscheme-settings.patch
+++ b/pkgs/by-name/ed/ed-odyssey-materials-helper/remove-urlscheme-settings.patch
@@ -18,7 +18,7 @@ index 6ac788ea..a5281983 100644
  
      @Override
      public boolean isRegistered() {
--        if (!IS_JAVA) {
+-        if (!VersionService.isDev()) {
 -            final File file = new File(System.getProperty(USER_HOME) + DESKTOP_FILE_PATH);
 -            return file.exists() && file.isFile();
 -        }
@@ -31,11 +31,13 @@ diff --git a/application/src/main/java/nl/jixxed/eliteodysseymaterials/templates
 index 5fa546bb..839eed44 100644
 --- a/application/src/main/java/nl/jixxed/eliteodysseymaterials/templates/settings/sections/General.java
 +++ b/application/src/main/java/nl/jixxed/eliteodysseymaterials/templates/settings/sections/General.java
-@@ -83,7 +83,6 @@ public class General extends DestroyableVBox implements DestroyableEventTemplate
+@@ -82,8 +82,7 @@ public class General extends DestroyableVBox implements DestroyableEventTemplate
+                 langSetting,
                  fontSetting,
                  customJournalFolderSetting,
-                 pollSetting,
--                urlSchemeLinkingSetting,
-                 exportInventory,
-                 blueprintExpandedSetting,
-                 importFromClipboardSetting,
+-                pollSetting,
+-                urlSchemeLinkingSetting
++                pollSetting
+         );
+         if (OsCheck.isWindows()) {
+             final DestroyableHBox darkModeSetting = createDarkModeSetting();
