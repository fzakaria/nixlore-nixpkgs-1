From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] keyguard: 1.10.1 -> 1.11.0
Date: Wed, 26 Mar 2025 14:34:12 +0000
Message-ID: <393401.patch.781c5489a9e0@nixpkgs.nixlore.dev>
In-Reply-To: <393401@nixpkgs.nixlore.dev>
References: <393401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393401/commits/781c5489a9e0f86559973751be889bca8625f505
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keyguard/deps.json   | 1909 +++++++++++++-------------
 pkgs/by-name/ke/keyguard/package.nix |    6 +-
 2 files changed, 994 insertions(+), 921 deletions(-)

diff --git a/pkgs/by-name/ke/keyguard/deps.json b/pkgs/by-name/ke/keyguard/deps.json
index c59b0ad7ec06..4b9b192b6c8d 100644
--- a/pkgs/by-name/ke/keyguard/deps.json
+++ b/pkgs/by-name/ke/keyguard/deps.json
@@ -2,17 +2,17 @@
  "!comment": "This is a nixpkgs Gradle dependency lockfile. For more details, refer to the Gradle section in the nixpkgs manual.",
  "!version": 1,
  "https://dl.google.com/dl/android/maven2": {
-  "androidx/activity#activity-compose/1.10.0": {
-   "module": "sha256-T450M4dUyzrY0q1AX8G/l3ETthSjwGfUk6FHu0KBpiM=",
-   "pom": "sha256-+fNiZzO1EL6xmirguxrmbozWm0l5ucYiJ3hzeU7T3OQ="
+  "androidx/activity#activity-compose/1.10.1": {
+   "module": "sha256-HtE6UO27iFlidR4by1uKQgeiDLeA6iSP+mU6qz+xD+k=",
+   "pom": "sha256-5k22txJvtRI5S8PPQzKjiCgAnaqN1W7L5sDHMAshJ/U="
   },
-  "androidx/activity#activity-ktx/1.10.0": {
-   "module": "sha256-uQU4W2mydbCxvTx2XemWTmTo/hBcI9qkp3a95mwsMVk=",
-   "pom": "sha256-njf/aztEO7EgpEWtldPRe+coFwRN29n/D+NoHjbG/Jw="
+  "androidx/activity#activity-ktx/1.10.1": {
+   "module": "sha256-fBg4lRiaJ/16pZ/c9QKfpk+tKOnTkSmpyzDkC15CZ64=",
+   "pom": "sha256-QhNJDkzitXUOREUkbf6d5PZlXCEjwEp5qCSMyIk+K/Q="
   },
-  "androidx/activity#activity/1.10.0": {
-   "module": "sha256-M0MVwyXDutND/F9wt6USbiaP8P6jiw9dwGgQalKGiY8=",
-   "pom": "sha256-jU/034VtgqpjLg6Jj2UAd9p/t9TIuVE13lO8ETcyVT0="
+  "androidx/activity#activity/1.10.1": {
+   "module": "sha256-iTtzpLFtGcAzhnWtC5+lEi2cacRPYRhxvYxAfTviOmg=",
+   "pom": "sha256-CuTeiIl09c75gmYJAOwyoz8QlodQ23r6lDja7Bg/FOc="
   },
   "androidx/annotation#annotation-experimental/1.4.0": {
    "module": "sha256-WTDqfyH8ttDesroydIoO98j9LEI4SGBYK6fNIN65A3k=",
@@ -27,27 +27,23 @@
    "module": "sha256-yVnjsM3HXBXv4BYF+laqefAz45I44VBji4+r3mqhIaA=",
    "pom": "sha256-1JIDczqm+uBGw6PeTnlu7TR1lXVUhqZCc5iYRHWXULQ="
   },
-  "androidx/annotation#annotation-jvm/1.9.0-rc01": {
-   "jar": "sha256-Mjbh5ExB2jeMGsm1Fb7gUB2NxRKZFGUQCstN/mQFmk4=",
-   "module": "sha256-41/IFJnWEHWoUZua36EZZLOLa9iApdlAL8cPRdYDqJY=",
-   "pom": "sha256-mi6nrqs5zVj0sqj/1cuyUGlkpb9yf4eyJw8II/xI1Jo="
+  "androidx/annotation#annotation-jvm/1.9.1": {
+   "jar": "sha256-HjQ5F+vye6lv5NxSscrX/TK3OPvGNVu2zVs7MF1yEtA=",
+   "module": "sha256-A/tlkXfIYY5HQlklwRvJHzhHA+omwmW+myXNeSkrURw=",
+   "pom": "sha256-ibmcIY1gAZMWtQqreYFnB7whaWyJagMOGxrgOJYby44="
   },
   "androidx/annotation#annotation/1.3.0": {
    "module": "sha256-lRbCrkQoTqC9PQ6t4O5jiHm3CMvjHjr5K6lsMAYE68M=",
    "pom": "sha256-BJUXxSVqS7yFKfzckMTqrzWBgKwgXJFmB2ffJkZe+7A="
   },
-  "androidx/annotation#annotation/1.8.0": {
-   "module": "sha256-1ZCg2OAvQF3nSejcgLdB3FA8bj5MnAFtYU12tl8LWe8=",
-   "pom": "sha256-fDjBim6KzHvYjvrNfhR6iXqUW5nbci5U4LnOJEYQLVs="
-  },
   "androidx/annotation#annotation/1.8.1": {
-   "jar": "sha256-+l5n/8xSoEE/SznCc3tDwbpsaXW0vUpOqGJ1SedmKFs=",
    "module": "sha256-5jhuha/dhlBE4hZXXkk+05pjpjJb2SU3miFCnDlByLU=",
    "pom": "sha256-txIll07Ah+uWwl72gZ9VscIvUw6FykRrpzX7Zu0E/1w="
   },
-  "androidx/annotation#annotation/1.9.0-rc01": {
-   "module": "sha256-pfrT/iNOfbUWFUmVLda8euGOUUveZrXDwJUKAV8Tte4=",
-   "pom": "sha256-h8QBC6k3N+a2NRlltpZYMBXJ5rWJ+/v0Jfw8KsvuN1k="
+  "androidx/annotation#annotation/1.9.1": {
+   "jar": "sha256-ODIq+nNFw34pxl7IhSF4rhwm4jCWoGNNB6SjiTkx9Yw=",
+   "module": "sha256-8gSwW3KKl1YXGLxxYkLkfGKcAIWoDudPylPU1ji8vj8=",
+   "pom": "sha256-xzOIHC4X1ffIZhzAKpFZyxYLeyCUon1ZORbIfT4lBjY="
   },
   "androidx/appcompat#appcompat-resources/1.7.0": {
    "module": "sha256-18ygtVPsEJ7yCscK5kOPWE/Gu16yaaf1tAmOAsbWh/k=",
@@ -114,10 +110,14 @@
    "module": "sha256-8LeDHBJwiUIuZJ4NgLA5ZUibkT31TJS5Zopsy2RZQcs=",
    "pom": "sha256-SbWv35wXUTHOLIdrBpJkdPBFbEw0hTvgaeHPtHJe6Tw="
   },
-  "androidx/collection#collection-jvm/1.5.0-alpha03": {
-   "jar": "sha256-o/liws1guFkyk2RkNKEZU9o2CeZftScnFsCi9KvVT7k=",
-   "module": "sha256-Q6GFHO4ZTKIWhCfOHXRUD0JzD2oS445PbZpDRU2MaX0=",
-   "pom": "sha256-sdzqq0cjss1t5SeM2OahTTVqmVwyKGGhxrxaDJHbRvs="
+  "androidx/collection#collection-jvm/1.5.0-beta02": {
+   "jar": "sha256-cLNZJOS6vN/6N9Dlde4DnFai2XEjNCYkxItgMjNwQ0E=",
+   "module": "sha256-yWJG1TMsMZqFSrXS9FSuxp7B+OxCE8y9w8Jveoqq4Rg=",
+   "pom": "sha256-DHhItMroK4NUQVzDv8UOSBU38sDsOHLDdyi2AJNawAw="
+  },
+  "androidx/collection#collection-jvm/1.5.0-beta03": {
+   "module": "sha256-3myYk8ovVSv1GKyWFu3M3/2styewBiain7HuTugEiRk=",
+   "pom": "sha256-4yC6gEGViPnZt3djDJ2aeMEtW7yrUVZ80/He7BNYl7E="
   },
   "androidx/collection#collection/1.0.0": {
    "pom": "sha256-p5E6UnWtaOVV0mEuvowUw2exU+FMpIoYcqZImQIOVO8="
@@ -125,9 +125,14 @@
   "androidx/collection#collection/1.1.0": {
    "pom": "sha256-Z+kGbKSs/cbjzFCCk8MboDmAV/8Rjk9wseGBPJo0VtE="
   },
-  "androidx/collection#collection/1.5.0-alpha03": {
-   "module": "sha256-/L+bJXlOynlorwhslzoHV3YoHQnHoyyoQs/o7JvBb4s=",
-   "pom": "sha256-YCeWmxct0VJRQXHdPyCOLJ+MTYIkHTrnD8HwhtWtED4="
+  "androidx/collection#collection/1.5.0-beta02": {
+   "jar": "sha256-EuHeKUf/7mrGOEX1EEVH5zzk096Y0LiGwSj1T+57QBg=",
+   "module": "sha256-XRtuakhubfGGt+zxG0YZ9qnNJjWzMoP+7vVCC7jK4lc=",
+   "pom": "sha256-dYjYKThPGuEmvP8qMD3kIZH43XcHuMyNv/NHNyGhC+A="
+  },
+  "androidx/collection#collection/1.5.0-beta03": {
+   "module": "sha256-pMxQnMFETJoxeq19a20by+ZkovLMYLevBzVo/lPlY1c=",
+   "pom": "sha256-fJ3ELH4fpVecA4OdkhlJf3rjI4uOjRouWBuZurxKW3c="
   },
   "androidx/compose#compose-bom/2023.10.01": {
    "pom": "sha256-brBsrckwx2qUp+PRzAYIkCdbYUJ7lpM9YFT09kHrGeE="
@@ -135,93 +140,93 @@
   "androidx/compose#compose-bom/2025.02.00": {
    "pom": "sha256-yzzVxBvXkTcsRM3RNkbuoELXaLS4ZS4bcv37gcLUJ0U="
   },
-  "androidx/compose/animation#animation-android/1.8.0-alpha03": {
-   "module": "sha256-OkaEc+HUXBAZBfiz0fVHYwQYeV5sNuCx98qEcGntc0Y=",
-   "pom": "sha256-jrp8nHOcYCm/MR4yqirDFSg6r/2jvLFdACeF8pwZC1Y="
+  "androidx/compose/animation#animation-android/1.8.0-beta02": {
+   "module": "sha256-yP9HUqtUv6HMtwQH8JhvEjwBGIXzp4qENSiJ4yWawcw=",
+   "pom": "sha256-JKlGCbyXtPzCmNiDKzW/IWnC7ND6qLp2BRxOLv80+4U="
   },
-  "androidx/compose/animation#animation-core-android/1.8.0-alpha03": {
-   "module": "sha256-NDy1gaDIV0sCsfRzIxyhG7exNcja+MNJFOQmJgWeAdw=",
-   "pom": "sha256-38kk9Sxf/7VZL/tlYRnKU00Z3HG3klIGKV9pMMZ+C4o="
+  "androidx/compose/animation#animation-core-android/1.8.0-beta02": {
+   "module": "sha256-Bl6YxPZYYEWIheBo87q/aca5QrUmWBGoSQzhebSFPlo=",
+   "pom": "sha256-qhHL6+7dVRgpi5+DpxGfSf6FoyfPMCauRCp0dOHzKuA="
   },
   "androidx/compose/animation#animation-core/1.5.1": {
    "module": "sha256-zSgNO42/hfJRFTEpzGf5KLySjf5+nkEPGFitMx2ki2g=",
    "pom": "sha256-Ht4kLiN+Fq3bcJygUfrOrev7bhPsxvM4lebjS7aVeRI="
   },
-  "androidx/compose/animation#animation-core/1.8.0-alpha03": {
-   "module": "sha256-r4SueHcEQ+JX9scYoEh9mIwe8YBYl7X2x+v2M1MAdUw=",
-   "pom": "sha256-UA0Hrtp1lEpuQudvrzlRn2quLWeW0/IfbCrYGhPDhW0="
+  "androidx/compose/animation#animation-core/1.8.0-beta02": {
+   "module": "sha256-solMZ7yPFMA5n7GVBX8Y5cgS0KAtrTCOdsp9Zka5pY4=",
+   "pom": "sha256-0Z0CFvwI82VxVatCP3EGJ+zUPHbAPJwrTJBlYaeUnPo="
   },
   "androidx/compose/animation#animation/1.5.1": {
    "module": "sha256-xilK6R0drw5wV/oKZ3TczsuU8d9B7V0JzqCYXgSOlUw=",
    "pom": "sha256-IvTPAxFd2wUzSXrRf6doqmIu6nfhcN4lLm/KdlvX46I="
   },
-  "androidx/compose/animation#animation/1.8.0-alpha03": {
-   "module": "sha256-VYZNjTa5Kr3jUa092kQz9VFvsPVV8yviLRR+NgwEIAs=",
-   "pom": "sha256-ACDvsEWaJnqWK6uRSTkl73P7FtJ29TOFFsNyDPUXwqc="
+  "androidx/compose/animation#animation/1.8.0-beta02": {
+   "module": "sha256-nYALmaEPiHLawXmYCL+F2hglBZi8Fx+DbUje5dkW9Wo=",
+   "pom": "sha256-tHdbJ5ZA0F3ov+ymCzacxTTw3U8iM+KhC577vWgQlHQ="
   },
-  "androidx/compose/foundation#foundation-android/1.8.0-alpha03": {
-   "module": "sha256-Y/unKuln30RRpFGG5CLSXn18/ILTsCkH5+xedK+qSpM=",
-   "pom": "sha256-v6vocvcoIQD2MawMLID77TlvZ2qHe45fHZ6WPoZIYpU="
+  "androidx/compose/foundation#foundation-android/1.8.0-beta02": {
+   "module": "sha256-o5q8ycXexqbfrYoq8lKbXOOUz6ouXWxdY8mmey2CYgs=",
+   "pom": "sha256-K5p1qW9GLhjNbCuApxuHXBhBI38tMvKWkX9j/VxbvYs="
   },
-  "androidx/compose/foundation#foundation-layout-android/1.8.0-alpha03": {
-   "module": "sha256-vDIFeUhHXHfeq3ZB20GbXgCngLfWHdFaq3vDKkqe7oU=",
-   "pom": "sha256-C+N+5R3dqxmtXfXbqF80U6njXcso+yAT0qNjpXBTYK0="
+  "androidx/compose/foundation#foundation-layout-android/1.8.0-beta02": {
+   "module": "sha256-4tPbQSKPWdDn1AuPhrMQgxQdKUHe3k1pkXjAZ5ugiSc=",
+   "pom": "sha256-banTMCbuVNXUclewegwBiwg3RjVNKB7jCSYsOPnDymY="
   },
   "androidx/compose/foundation#foundation-layout/1.5.1": {
    "module": "sha256-nvvderuL3xYlJmpCpWAWgDLRwN9wRsNbIFwmaKVyccc=",
    "pom": "sha256-70oFvO6JAfgCW+CSHIVzyh4HBJsoqWpPxzPM8IsCOSw="
   },
-  "androidx/compose/foundation#foundation-layout/1.8.0-alpha03": {
-   "module": "sha256-0zDZp1iJuG97JtP+j0JimQ0oKPko8tTb8wQ/Y/vpoi8=",
-   "pom": "sha256-xGnNzSsF45sAvsqvNhxxmvHMN/kVEdulggPp/9yzt/A="
+  "androidx/compose/foundation#foundation-layout/1.8.0-beta02": {
+   "module": "sha256-HbRl/dpPmWy3o/sfUMtWGoAsj3+BqIuGxVjIZ3QHSuA=",
+   "pom": "sha256-ufANfWDHJF+520+M0ZtqCBHqWbQ/JabACMHgqnaW3CE="
   },
-  "androidx/compose/foundation#foundation/1.8.0-alpha03": {
-   "module": "sha256-zjQd9Feu6IuYYmajfN5FZuLkw47rLi3SD5lcSZGfmxg=",
-   "pom": "sha256-IVD+4u0aeLFHjPuUCsuMbx8ywNqfKyy1vgc0fbuvpN4="
+  "androidx/compose/foundation#foundation/1.8.0-beta02": {
+   "module": "sha256-yKBd60BUWOCHv9WiTviaNx/qp8FJNNNoTGNyqLesgIQ=",
+   "pom": "sha256-ySh0kWBQimiLTaDac7EVErVZ1fTHTGktEsJFDUOFIno="
   },
-  "androidx/compose/material#material-android/1.8.0-alpha03": {
-   "module": "sha256-WIq5iy4QMuaI+TNDToejXXxdRTHrMyL0Df+wMKO4bVE=",
-   "pom": "sha256-77tBL/YP6ZVRgHNuoCR2FTTMjNOqjoeJWLjOgLXml0Q="
+  "androidx/compose/material#material-android/1.8.0-beta02": {
+   "module": "sha256-nt/BV5IIK36oedYjfO1z4Rrtm1sIBGPut3fuZDdMCxw=",
+   "pom": "sha256-qenYFUrSHnEZj9Z2oM0kgfdUPT2oJA/dtubSRVp/1K0="
   },
-  "androidx/compose/material#material-icons-core-android/1.7.1": {
-   "module": "sha256-Sv81BOtCupbOJ7Jyk7klCHxMvt7UnHUTV32cSXe1FlY=",
-   "pom": "sha256-JeaIRF3Vir1N6b8fNE/lwjzcypBKcXcuTf5FrmLzIIU="
+  "androidx/compose/material#material-icons-core-android/1.7.6": {
+   "module": "sha256-eietGojQmSEqfhomiis0BXeFUrAtAgvl8Gprn2o+yUI=",
+   "pom": "sha256-DyMnhhbx+raN5Ipg2UQGjelGROS3JucFqIHB53gJj9Q="
   },
-  "androidx/compose/material#material-icons-core/1.7.1": {
-   "module": "sha256-1F4XVXWyk+Q5t2Op+Q4n1usxNJJ0EG1n02cDBgmkxG8=",
-   "pom": "sha256-8BQHK2PN0i/KrMpcImKIVAOU3mNSJm4Tl/tq5RyyxEg="
+  "androidx/compose/material#material-icons-core/1.7.6": {
+   "module": "sha256-sRuDHpv+L6ZMeSiVb5/otZT4uPQLQliwmEAGKz9Wsr8=",
+   "pom": "sha256-itunFh4OocV1LwuYYW7lKi2Jm5qgYHzzUA+lQyquXEo="
   },
-  "androidx/compose/material#material-icons-extended-android/1.7.1": {
-   "module": "sha256-sklVtRm8tvZ8QNBWqF8hUJOmd+ejQBgfoZYMj3594hQ=",
-   "pom": "sha256-Dt4Y/fEP2F5A2Si8qEiDjpMOj1cAJfSpb+KSBTWRApM="
+  "androidx/compose/material#material-icons-extended-android/1.7.6": {
+   "module": "sha256-YGlqfsGPzoI3DMbiFqT56yFgMth8q0A0LjNKdHI+vas=",
+   "pom": "sha256-JdIXQwTDF55rO/3YzjzpXJCpLEvUro4Me5QeWBeEAGA="
   },
-  "androidx/compose/material#material-icons-extended/1.7.1": {
-   "module": "sha256-+Aro8v2w2WMZmg2LzewwiELRoWVHeksvSBbrhPBm+dA=",
-   "pom": "sha256-wt5sb3ds75gKbfsFPhvKx9m3bARNROHhNlSRHGP/NgA="
+  "androidx/compose/material#material-icons-extended/1.7.6": {
+   "module": "sha256-7NczNuE23rRe267g3qEPelSQHh54FcS9FicJeXmJN4M=",
+   "pom": "sha256-rFSvA/qAXWNsC/pFi+Fqw1mL+7NtvsGA9loGGFA/o70="
   },
-  "androidx/compose/material#material-ripple-android/1.8.0-alpha03": {
-   "module": "sha256-Dscm24u+fIJhzo9ZlBuo5NEcRRhfGci3pNizNw7OKqQ=",
-   "pom": "sha256-hAfbhj+gaR5Q9nStxmwJuhAhumzLhPoklTpl7MBduIg="
+  "androidx/compose/material#material-ripple-android/1.8.0-beta02": {
+   "module": "sha256-nFdYDlvk+ZfzADPXOhPx7U7DqJ7XTBxTAC9vTcyIohs=",
+   "pom": "sha256-VjovZ/d01Bq+f3n9efxLApC2Dt+paenCdj5pY3W0iCM="
   },
-  "androidx/compose/material#material-ripple/1.8.0-alpha03": {
-   "module": "sha256-PTDxSpyoYmX0I3hUzkkEPzotZbJ/QnQ7DUL1jPnKFXw=",
-   "pom": "sha256-BjNSZh5lG1XCZIcLgUUlg0ZeFuwcJ95+YfoTs+PYpCo="
+  "androidx/compose/material#material-ripple/1.8.0-beta02": {
+   "module": "sha256-S48JURS7UGcNr92B8QERbN/oqYWdJWV1JkwBt40uWYg=",
+   "pom": "sha256-L1fG/T0X2HUizNt2sfXQYcg8wkhKDmMylf6hYIsh0/s="
   },
-  "androidx/compose/material#material/1.8.0-alpha03": {
-   "module": "sha256-p/hhauAQ8/oE1iaD1yEnu4fjXp9gsVv4IuhHW6FPj9g=",
-   "pom": "sha256-SBMSi8FrUjTAs350zd34yLoPY4u3N6lSOMajokbDvJ0="
+  "androidx/compose/material#material/1.8.0-beta02": {
+   "module": "sha256-4Hh8kt7Dgw0bcDDGcK2bN604d5hEKxXMk0L80dD/jP4=",
+   "pom": "sha256-epha2fTMpLaX0teToIDxB/OC54X0t+VcC1nsGbCexSc="
   },
-  "androidx/compose/material3#material3-android/1.4.0-alpha01": {
-   "module": "sha256-M9j5B+N+Bxaizqb4cyGb4aekSJV1lQs63JfSLT30+f8=",
-   "pom": "sha256-FYnEnL2u4xoLUha8RNPYtEWGjzp3dYxyq9dhgRcu02M="
+  "androidx/compose/material3#material3-android/1.3.1": {
+   "module": "sha256-KCga/SeeyHWhJzZ2nPgKz8bBtNJPhgShAyPS/z0sjjg=",
+   "pom": "sha256-zSFP27CCUhJIjE4Cxw/MDXpoiAdmoOKj3RGuPlhd3Co="
   },
-  "androidx/compose/material3#material3/1.4.0-alpha01": {
-   "module": "sha256-igOiiUr44dhBOUFQCxVi8KyvBLu8U+R4uvw9DRt5PG8=",
-   "pom": "sha256-bIUkbPX81pk6X78NQPcAS/3s0EwecXQ4203ouW/iZs8="
+  "androidx/compose/material3#material3/1.3.1": {
+   "module": "sha256-nNUeKtICSvTKdD6IN4dGQJcWKlulTRP2ojR7MBS9S6E=",
+   "pom": "sha256-TcHJ85BJwmS3Em3oE8MlI4EmUBDTH9kycxZ++rtd5gI="
   },
-  "androidx/compose/runtime#runtime-android/1.8.0-alpha03": {
-   "module": "sha256-Y1Ci9HzyL3BEqvw4S1bJuQaLm6YMW/CkZRa4BWN1pZM=",
-   "pom": "sha256-+Ch8CgbGDDJo0Sn+t0MYOFTY+mhaJw3gnEv5WTI9oD0="
+  "androidx/compose/runtime#runtime-android/1.8.0-beta02": {
+   "module": "sha256-xYhwCefJpO2bK5uaA1+zvGbH0j1tftkiiPkA75ScvEg=",
+   "pom": "sha256-Hd1tJ1XbCIrWFHH5tIKkko+DJ5tZRjcJThHCF989a3M="
   },
   "androidx/compose/runtime#runtime-jvmstubs/1.7.1": {
    "jar": "sha256-Hwg0fdVRX6enZNbJchpD450k2kbSe6VUupROVzzwVBI=",
@@ -232,9 +237,9 @@
    "module": "sha256-FPU88sgBBcde61vxmQRDmtXfpDJ93ZRIKdy3KDraCWA=",
    "pom": "sha256-NB5w5ZLSQyjAvfAz9nk5Wz1r6Ps/T/hh2GBkvUrZw3E="
   },
-  "androidx/compose/runtime#runtime-saveable-android/1.8.0-alpha03": {
-   "module": "sha256-rhny8nws+pqNpqt4JGR8qULIVGf+Gb8qHrXSZBXN64w=",
-   "pom": "sha256-5QirXIA9crZYffINwTJOscP8/YeBCbYBvD+ZdEkr440="
+  "androidx/compose/runtime#runtime-saveable-android/1.8.0-beta02": {
+   "module": "sha256-cH7AsOKnpZftfLBw5jikVkfW1JEEaDWMlt1iy5WCilc=",
+   "pom": "sha256-ywzrQ5Pg5XTy2lzPJuUWYQqXmIl4kNVikn7f4Wzmht0="
   },
   "androidx/compose/runtime#runtime-saveable/1.7.0": {
    "module": "sha256-V096AtKqST7Zo0pfOFZyJm6XS77qNQMnRU6gCL3S7Zc=",
@@ -244,9 +249,9 @@
    "module": "sha256-Oflyur/Hr6pqaiVKqqoMOh8NuG3tFtMuI2CYifXnyQQ=",
    "pom": "sha256-VaB8OTTVFOaIK4UBYwUnXf/1+8Bs1uG4JNK2pY0VuFI="
   },
-  "androidx/compose/runtime#runtime-saveable/1.8.0-alpha03": {
-   "module": "sha256-gqSBbLtVPuHmUFwYoDLAy76LllGMJbyKBtLmm0Exnug=",
-   "pom": "sha256-YBz9nw5manFdfuNBeGmLz1DVNTs/HVmpZxUzM7iKg+k="
+  "androidx/compose/runtime#runtime-saveable/1.8.0-beta02": {
+   "module": "sha256-kXUMKWWFgiFL5ptxsBelmKmjH9iDD3hx66fuUQtgj1k=",
+   "pom": "sha256-sNRPR9naBQ1u/ANvxPJXh9k6EzW2/1VEfiTe1W44rcc="
   },
   "androidx/compose/runtime#runtime/1.7.0": {
    "module": "sha256-e5NRsP9t+SdtAtQPEnZa5Vv1xt+4/430x338oTj7n8E=",
@@ -257,17 +262,17 @@
    "module": "sha256-vm5K+8Xjvo8ktfHWAsu9OvRt4mKT1ievVsQg+kQN0KM=",
    "pom": "sha256-AZRQeUquDM7bwmE95QF6n0Q/h2IjogGsSvDcU44bD58="
   },
-  "androidx/compose/runtime#runtime/1.8.0-alpha03": {
-   "module": "sha256-9fCOAcOVnvsyYQxjaeT7x8YvrprLDSXbXGpF+bdAYX8=",
-   "pom": "sha256-9vLNbJ+zKFEX2L/Ln8TvUEn697Q1iGhc/A47xLiNYyc="
+  "androidx/compose/runtime#runtime/1.8.0-beta02": {
+   "module": "sha256-y7Ybjeg9xodRKhxu9VilACVJ0YYKVi9nguqpZilhFuM=",
+   "pom": "sha256-mZi+DLIT5779Ad5t93PjBixtblNwYmdGfby9440+uYU="
   },
-  "androidx/compose/ui#ui-android/1.8.0-alpha03": {
-   "module": "sha256-7PHfjVvd+2+DMglBNNjkbV9O63vB3J9BIKZLbKWH0/A=",
-   "pom": "sha256-akkbFQQdjBPLDUeKwXxyo6zZ0TYGkA2boWxF6E29+JI="
+  "androidx/compose/ui#ui-android/1.8.0-beta02": {
+   "module": "sha256-u6gcfjiBmP8NZNIqDIPFxIsm1QAhGyCF7BuVtuYrdHM=",
+   "pom": "sha256-19E6u9dav25utfrMJNMSGxBRSJtWAL5I4RWuMcSdSAY="
   },
-  "androidx/compose/ui#ui-geometry-android/1.8.0-alpha03": {
-   "module": "sha256-RmDAb7TMHHRmHHbhBtDcbCIx/PZj3DK5Th0PJW8TNQs=",
-   "pom": "sha256-/lksisVRKs6kiANmfBmcSKpol5EIZ1Sc5tFp9IDBej8="
+  "androidx/compose/ui#ui-geometry-android/1.8.0-beta02": {
+   "module": "sha256-MBjlNrpMjWM8SnCFMVC6PxvchJIOp4+nJ5uRiqqRHus=",
+   "pom": "sha256-LsVNYYPnryPq6sHsYRC9FxoWKqKT1DU1gc7WlR0oUyc="
   },
   "androidx/compose/ui#ui-geometry/1.0.1": {
    "module": "sha256-4v6ktWj/k+NAvEsYyKPCqbr98+EhDZ7TADbB2YiL42k=",
@@ -277,13 +282,13 @@
    "module": "sha256-+3i+EqbPz9OkBQTlj8PBO3V9XXPF3/lphgPWzcX/t78=",
    "pom": "sha256-5FeEQcKfvr58/FynvryjitVvdfN+75cXGNptW0Tq6gM="
   },
-  "androidx/compose/ui#ui-geometry/1.8.0-alpha03": {
-   "module": "sha256-YqSplXc/C1E5xBMZgyO6kZ7RX0nbKb1Gm0jhHR45eeA=",
-   "pom": "sha256-8b5pGNKsq7w52rw3LpUNqpztH6GAfgP/b4mtK+XZ2Do="
+  "androidx/compose/ui#ui-geometry/1.8.0-beta02": {
+   "module": "sha256-p91cJoZJFabwaWYf0+upQxCl3CzNP1skUQN6A03fJ4Y=",
+   "pom": "sha256-AQsH+s7gSoP9/lmzLLsku7odHM3ArMOedPxdHoiPeB0="
   },
-  "androidx/compose/ui#ui-graphics-android/1.8.0-alpha03": {
-   "module": "sha256-KOtIfexuyBekGJ/faBj3WrGWAG10MfaK+THhy7K8YHw=",
-   "pom": "sha256-ztPTN+Hxeqwhx6aweruEVVApVNoWlxBgwd9AEUr6FhI="
+  "androidx/compose/ui#ui-graphics-android/1.8.0-beta02": {
+   "module": "sha256-crUm9H1R8+V5YA3Xyy/mn18RJUFPny7RG5nQiC22RT0=",
+   "pom": "sha256-Sxpvl6/S7gA0EjNral/G+07357i1K4E58VI6opBsdrM="
   },
   "androidx/compose/ui#ui-graphics/1.0.1": {
    "module": "sha256-rZzkDe7HIbiYjEOrhH2APQC+6Ixnz8g43uVlaR8125U=",
@@ -293,13 +298,13 @@
    "module": "sha256-W5eZynQptpDtmg4QQXgCI7nPrpH+YY2JbRwmZaJ42hI=",
    "pom": "sha256-1Cg/EJklMwBQT23rzwwl9NB+vhvX2eBuY8HwW0QSgKc="
   },
-  "androidx/compose/ui#ui-graphics/1.8.0-alpha03": {
-   "module": "sha256-t6ZWxNvfbGhIb5KN9T1B95IAUzodc5Zr2csfWVD7soQ=",
-   "pom": "sha256-g9Xqhn1sPFBg60vthm2l+t42yxb7deAc0nYfAKxM2W0="
+  "androidx/compose/ui#ui-graphics/1.8.0-beta02": {
+   "module": "sha256-xAXY6r+bV1N7bXm02dEdPYfciCtnCNiMTfF92/Osmh8=",
+   "pom": "sha256-cj1DzdWWPMwR84Dan3EpYOCpQX2W00GSzDK7BzuYy9s="
   },
-  "androidx/compose/ui#ui-text-android/1.8.0-alpha03": {
-   "module": "sha256-wi+Pn/NBv/JQ45VJbV2aRKJ/SOfr4WEh4l2yydj9s3o=",
-   "pom": "sha256-RXCXZ1HXZBzpNZ5MvrEVcT0AXDQoIhWTtdlUPghOKNo="
+  "androidx/compose/ui#ui-text-android/1.8.0-beta02": {
+   "module": "sha256-qULGlcouEz6KTqSnre+fQvrwtTz1RQuF3FUoTqWXWqM=",
+   "pom": "sha256-RtwBBkHjOagYjF4QI9XEtdQTABB4ZggvJ4kG35MtliI="
   },
   "androidx/compose/ui#ui-text/1.0.1": {
    "module": "sha256-Q6HslNPOzF870g8cU1UasDoLpyivGHGnS/I5xBh5Xxs=",
@@ -309,13 +314,13 @@
    "module": "sha256-uL/urrR9YUxlsTGmFQS6cF/05x6p3JxIXbbWJt8Zri0=",
    "pom": "sha256-nvdG0Zibq+foYkMcozdrVZuAhakXF/jVd25AAaZe+iE="
   },
-  "androidx/compose/ui#ui-text/1.8.0-alpha03": {
-   "module": "sha256-CLpcP7rIAMAEqOoUpzVRr0jwu6K+lMt2lBJMzxe3FEs=",
-   "pom": "sha256-XpUD34YMzNhSrhLJgTR3Jpn/zOjrvywpn3OpcfNF1qI="
+  "androidx/compose/ui#ui-text/1.8.0-beta02": {
+   "module": "sha256-Yc+nDOmBoWQL8zeEI42t1bNYjp6pm0GZJWbiW/vr2Rg=",
+   "pom": "sha256-EXJYUmkTgTPmFEkYvETH8wqk4RlEfRV7JNIeRLSJGmU="
   },
-  "androidx/compose/ui#ui-unit-android/1.8.0-alpha03": {
-   "module": "sha256-xMdeu2+EKHcJSbIKqcIgqBXhdlhENeTgk0T3asWpAg8=",
-   "pom": "sha256-Y7thrinydEBOVeTSb7GUnMcgbI4bh/fZWyqe1bgjFFM="
+  "androidx/compose/ui#ui-unit-android/1.8.0-beta02": {
+   "module": "sha256-zYWDxKgxOHCgV3NaPscIJ4OxhFSJCD1St31iJsu/UGU=",
+   "pom": "sha256-/DhEDjj1YF1Il5SpkyluRuOw/IKRo67XaVV4vs/u5Co="
   },
   "androidx/compose/ui#ui-unit/1.0.1": {
    "module": "sha256-PbEuW0fW9tqR7Ub+uQL+URKCyEbk7xr/u5FHefprEII=",
@@ -325,17 +330,17 @@
    "module": "sha256-BMpIt6dZRpZTXMJeGo8cMteWb80yKTJslKT5D9bVR44=",
    "pom": "sha256-nj6Heqx87vEkWZGzQv6KBsfXsoiblEVo8r4jAXTcWOM="
   },
-  "androidx/compose/ui#ui-unit/1.8.0-alpha03": {
-   "module": "sha256-3o+7hLPicpQdHRpM6CqWocFzsLfFaes7X6eOvh1mvz8=",
-   "pom": "sha256-lmjkb9m0EZB5K2XGarM0YUVmTN3rPLlIfX8dBkEjGlw="
+  "androidx/compose/ui#ui-unit/1.8.0-beta02": {
+   "module": "sha256-OeRHPeb58+3ePMaM/dHsOb8uS41shrH3864KpRtmJxo=",
+   "pom": "sha256-OUgEWXo8hBg3z9pPoYDie6l5ktNEUBNZN0QX2VUJUM0="
   },
-  "androidx/compose/ui#ui-util-android/1.8.0-alpha03": {
-   "module": "sha256-rKr9W1yOzJcS545ePEgThSWzYi1jU89ofnUqye4X33c=",
-   "pom": "sha256-4n2K2M93uXEGMQiITz1V/SC32qthBKkFtrM/6CFJrHw="
+  "androidx/compose/ui#ui-util-android/1.8.0-beta02": {
+   "module": "sha256-M23KcDPlVCAZGxIOP39ydVLE2XJcpD8t0w6787SkpiA=",
+   "pom": "sha256-TE2K/FYs5BCGiWsEBvmsq2Elm3YgNkDxt8zCkaakjBg="
   },
-  "androidx/compose/ui#ui-util/1.8.0-alpha03": {
-   "module": "sha256-2yunMaNKP4HsPdW3HxydPsoG+T9lsvIkwQOT3TtFRpk=",
-   "pom": "sha256-s6TdrUVdcjYPnRQiHYgMb8poteNAH8iPtS/qxamCq2A="
+  "androidx/compose/ui#ui-util/1.8.0-beta02": {
+   "module": "sha256-PbqwK0P1/Q6L+I7vA7a8WPaCQL67zCd4faezUsuZuTQ=",
+   "pom": "sha256-aOUnelM66PhCupReK+y3hPqLqxwqPpHzSrLCSW7wDf0="
   },
   "androidx/compose/ui#ui/1.0.1": {
    "module": "sha256-VwMaasm2DltWeS6/XN5uFoEv9WbtkZDL0YiwC0bBN3k=",
@@ -345,9 +350,9 @@
    "module": "sha256-UHQwhe8wRLiCQnbAlIWaLHAt1TJiVA9CJilQoQCwZnA=",
    "pom": "sha256-GkpGO3kFc5w7d/M8GOi7mZ4++l/cbDdKN/xpWlojWyY="
   },
-  "androidx/compose/ui#ui/1.8.0-alpha03": {
-   "module": "sha256-S8Gp1o/YgkQBrPFoUJG+MPJdEVDyHCFE+Vdpkbdsrt4=",
-   "pom": "sha256-JgGHCal7M+bWlJFM0Ot6hdQvuVYMLs2wMOSnTLMWxuM="
+  "androidx/compose/ui#ui/1.8.0-beta02": {
+   "module": "sha256-T8fz1Uc07o4e0P9wRc/xpStGcRhmTztjEORQC94Ja5Y=",
+   "pom": "sha256-KgzGg27UbN8shiNM4uVzan2VlnxQJy2Y7EuZ/zIf4TU="
   },
   "androidx/core#core-google-shortcuts/1.1.0": {
    "module": "sha256-UOPdyUI2kQ5hRYijrCmm/XZbg526DMWDmkmNMYKX+I8=",
@@ -357,9 +362,13 @@
    "module": "sha256-vum0RmT/N+LiIuvN5LMOOClKP5J0Ue3GEf7H9FT/pEI=",
    "pom": "sha256-QXxqoCeex42wL+OV1AGgm8qqnYLZNRSKPi3pD9842Uw="
   },
-  "androidx/core#core-splashscreen/1.2.0-alpha02": {
-   "module": "sha256-gcUBgXOMI2x53hhnAYoawlCY7PSjIv3QhkVl0rfRrww=",
-   "pom": "sha256-grny/oQ9L34E93tuE042pspul7/rEfpkxQTbWBUzR/A="
+  "androidx/core#core-splashscreen/1.2.0-beta01": {
+   "module": "sha256-RCY13iAXgU8L7gCCK5vJD6h/jw1cJQ3hHdxe/etKaBY=",
+   "pom": "sha256-AE9r8VwlO8nBe2kk5rNmIsVgBYlCzraTlU3snVRlfXg="
+  },
+  "androidx/core#core-viewtree/1.0.0": {
+   "module": "sha256-EThs+kbLv922pAWfFDVMAGkc9l09Y8NhiBioMybvPH8=",
+   "pom": "sha256-1PLtEXb6jFYSuA90yVKoeZFCqe02AioaI4/eWxQFgNk="
   },
   "androidx/core#core/1.13.0": {
    "module": "sha256-Lg5uXBIFt0YqDFw+MrWMLlJUNYEu2JlGx75nN0k7UeM=",
@@ -369,9 +378,9 @@
    "module": "sha256-6KbDhuF2XYcAEv7SIhFz1KLo0v1a7HMsUa+0qfRoRRk=",
    "pom": "sha256-4WiuVgZLjlpAvOQV75X/1agTq7VFbSd18P70Ju1J41o="
   },
-  "androidx/credentials#credentials/1.5.0-rc01": {
-   "module": "sha256-7R8pJLr8CuroWsNPoGLCVII47MqPRz3BozIz1QCPu9U=",
-   "pom": "sha256-1GJrjVIKqo8y1Kgjntrc1YqGFu+zgqunh4jHW8Qcfvc="
+  "androidx/credentials#credentials/1.5.0": {
+   "module": "sha256-jGbm4g2wLI6PwueV4vfstTQNduh/QvTUnlEuRb4UBRE=",
+   "pom": "sha256-glF+Cr3WtThbLuwgJq9ffjkQSb3NMpcLFv/jsgULct8="
   },
   "androidx/cursoradapter#cursoradapter/1.0.0": {
    "pom": "sha256-YtlciYUK8hAwsZ8U1ffs1ti8yaMBTFkALsmWJMqsgQA="
@@ -379,57 +388,57 @@
   "androidx/customview#customview/1.0.0": {
    "pom": "sha256-zp5HuHGE9b1eE56b7NWyZHbULXjDG/L97cN6y0G5rUk="
   },
-  "androidx/databinding#databinding-common/8.8.1": {
+  "androidx/databinding#databinding-common/8.9.0": {
    "jar": "sha256-Zsq4JjnawPbCQzRkwJOwdNYIxLuIfsOKm4vErJgSZzI=",
-   "pom": "sha256-KSlava1jVfvFJwmlbhcKLgFrZXmlx0Moa5NkaO4oyk8="
+   "pom": "sha256-LzxCpL2FmgVMNh4bUWRhun8tP5aBLYx8+do09KqFktQ="
   },
-  "androidx/databinding#databinding-compiler-common/8.8.1": {
-   "jar": "sha256-kDTOYjZJ4/aywUvOjZAADCXSsqHaIqr4qWGQO97Pc8o=",
-   "pom": "sha256-NSbZ4wp38x9u+eWy7Agq5fsG0VcM48QyAoT0wF1zH9U="
+  "androidx/databinding#databinding-compiler-common/8.9.0": {
+   "jar": "sha256-wERjpkvOqvgzNF886lfAQ7X7xogjtRrNaR5FeYfXDu0=",
+   "pom": "sha256-KXRopAgnOHN1es5wJJhFOX5j+uLWK0va6CssiYtaj7k="
   },
-  "androidx/datastore#datastore-android/1.1.2": {
-   "module": "sha256-z4KjyWZ7U1BlQV/NeNlditdD4CKS/nvg5nNGcpq4afY=",
-   "pom": "sha256-OX0S3x0f1x4kV6TlVbEObSXqIG8yXiWyUoSgzfTXkaI="
+  "androidx/datastore#datastore-android/1.1.3": {
+   "module": "sha256-Ia8ApjmgEA8JeDYh0Ews+v93ECTC4lYbqjp88mUJvkI=",
+   "pom": "sha256-UoEKEruUurmCJ8YYixKFydowJo1fuLg4Ijia143BQmg="
   },
-  "androidx/datastore#datastore-core-android/1.1.2": {
-   "module": "sha256-2tyszVyNMynqSda0kCC6HCvm6j2EyGXpVPEaJVwtx6E=",
-   "pom": "sha256-pCZPySuq/vLGDPtimGuTIG56dTlYqTg9yq+UlDiq3uE="
+  "androidx/datastore#datastore-core-android/1.1.3": {
+   "module": "sha256-k6ES7ejCFj+gy7PVvRwFI7gEvw0cbLZyCHfVm9qmH+o=",
+   "pom": "sha256-9B4kmIb5bWPtC4+gWFPbSDRSAWb7TUFCy6HM0VkOvzQ="
   },
-  "androidx/datastore#datastore-core-okio-jvm/1.1.2": {
-   "module": "sha256-H1ZyiLmnpFtVNqoSEft2jBrEnsUTnNF9JaFItWw/5Io=",
-   "pom": "sha256-gRrvNWgz63UZVpbXne9fDdEc6j8lnnhZKmNZGFMLKkM="
+  "androidx/datastore#datastore-core-okio-jvm/1.1.3": {
+   "module": "sha256-zVmKuJgBFPskrdXyfKxVldwxG2gi7jUnVC3FwFcWc1s=",
+   "pom": "sha256-A6bYrsZtSOpv1VS/p0vx77pOBIkA1WipNAoU8qVy3Rw="
   },
-  "androidx/datastore#datastore-core-okio/1.1.2": {
-   "module": "sha256-ipFbL2kNUMsfLhMAFHWRcNSPC8ldH5tcMzBsJneIRI8=",
-   "pom": "sha256-bu2bWPbx4OZR/X8/Xf3n5EZTp+hs62EzbFvI+nqhYrg="
+  "androidx/datastore#datastore-core-okio/1.1.3": {
+   "module": "sha256-SWvvC38Y/ZPd0+j/mrdvWq4YdDNrSpwe7n7YgjBdY+w=",
+   "pom": "sha256-qNiO7HMQohfDyzlAjArdOuyd+iuKJaia8av+HRMUegk="
   },
-  "androidx/datastore#datastore-core/1.1.2": {
-   "module": "sha256-j/zkbU7vBjgRG1p2OZU0DefJ8njh/0yMTHztKC/Hr7A=",
-   "pom": "sha256-JWS0Ny50q0tI/7OMhQHvj2fsMt8fpFftHLGI3E0sauw="
+  "androidx/datastore#datastore-core/1.1.3": {
+   "module": "sha256-8lm5afpDZrxe0WT0Alngj23e25rLD+1E3BClSnZ0p9Y=",
+   "pom": "sha256-R0vKoLsIzJYBd+VxG5sKaHqMo/EZdLMSDOLAU9CmDlI="
   },
-  "androidx/datastore#datastore-preferences-android/1.1.2": {
-   "module": "sha256-MsSnUtsEh9ZlrStbcJutbn4gpiKloaFKLGRWRAqX0vc=",
-   "pom": "sha256-YO4pzQg81YDZ5zdGmQSh1xCYPS64RmAIBp/u2F6JkYM="
+  "androidx/datastore#datastore-preferences-android/1.1.3": {
+   "module": "sha256-wa3gr4Xb1ZPOIMGpRPQr9tMW9+4rCAKS9kMneWlE508=",
+   "pom": "sha256-2Ajpz1bVA+/5RRA5hmlksHSB8/DqP8fgEMwHYSeN1us="
   },
-  "androidx/datastore#datastore-preferences-core-jvm/1.1.2": {
-   "module": "sha256-y+lM2ieu7gSdoUEMNJeowIEsLOYOsMnVu+ViYmWjABc=",
-   "pom": "sha256-9FS6f4A+jy2Hsf4RTj/WVmpE/L0KsMmPwQ32CB9WhlI="
+  "androidx/datastore#datastore-preferences-core-jvm/1.1.3": {
+   "module": "sha256-jUuuxy3XADVcSt/3NT91dMlHKa0ooV/Z4VCPYllsSLo=",
+   "pom": "sha256-QPd7mcpDHTWea5G1Fgb8EilaqOJmsQgu0ZpUCiEovAg="
   },
-  "androidx/datastore#datastore-preferences-core/1.1.2": {
-   "module": "sha256-8nrF7gGe8k0mKb5GEIrEPvRo28UtxUJzFY2psVJKGfE=",
-   "pom": "sha256-+SGbH93N3cT+2cz762bJlMjdA1G+6CYefgPC+EANeYc="
+  "androidx/datastore#datastore-preferences-core/1.1.3": {
+   "module": "sha256-/1gXB5+CMCjyAVpNkP9lmYuGAN9e6mIv1DHHxUy+818=",
+   "pom": "sha256-4JQxqWCBKD841vntXUIwGhHRtxPmuDAAA1Bl+hB2Z7g="
   },
   "androidx/datastore#datastore-preferences/1.1.1": {
    "module": "sha256-Cd1FIcTeV/DJYCZM6QZbcCEGU6TlMfl5B8ZWRFrdTdE=",
    "pom": "sha256-seCFBuNCMKIBsLZxA7qHirXL2fOns1z+KaiQoMHVQ24="
   },
-  "androidx/datastore#datastore-preferences/1.1.2": {
-   "module": "sha256-0J/kRp5912wdU3u7UwLBQxdmkr2kuc6QK3HmqFcP3RY=",
-   "pom": "sha256-3SP3vc4oBvOuTAZ5Ujl8dz8kxJTvetLc5Si1KK0ylrc="
+  "androidx/datastore#datastore-preferences/1.1.3": {
+   "module": "sha256-7zfnlS5MEN2TKMd9BHCmEXN5gKWN6u0GMb2ye00fwvw=",
+   "pom": "sha256-vkTXSLoTqcd7UxoW1WXUDPWZ+HKEpNPm3xnSu8Rk3EE="
   },
-  "androidx/datastore#datastore/1.1.2": {
-   "module": "sha256-3X18MDwbrGmfCc0QQbCCOwqixpi40tG4Lem3D69UKz4=",
-   "pom": "sha256-aP1Cm2XxJAKs6DKbrNFHlQTTuluVuHRIi4NmcpbnS6w="
+  "androidx/datastore#datastore/1.1.3": {
+   "module": "sha256-UEBVmDlYmeWwjibDQPlTaIOd9khhej1hSLxRgwvGynQ=",
+   "pom": "sha256-G+LnrIS9OYt8avVvMFOdlBSl5fI/XIHdGy7ofy7R3tY="
   },
   "androidx/documentfile#documentfile/1.0.0": {
    "pom": "sha256-ATKIqTF6VScGzmJfskST6CIyiFKSI+xXjPhVpa6cFuU="
@@ -449,19 +458,6 @@
    "module": "sha256-bXthnLEipKiiCSCHHbaohvOIQ/adLqqVISccLAi2NqA=",
    "pom": "sha256-p7ITPxYF5+mMFRg27BYoyPBki4FWt3Yx8vIZbiTNOzA="
   },
-  "androidx/graphics#graphics-shapes-android/1.0.1": {
-   "module": "sha256-mlUIyvAtePzycpOU6X57J6Q3hic+F8y2W/jhsApZgyQ=",
-   "pom": "sha256-gd57zIVJCE0QTVrzOxIPk+ENRUJKFaRUz6HyQwSqTRE="
-  },
-  "androidx/graphics#graphics-shapes-desktop/1.0.1": {
-   "jar": "sha256-8wXB4aw+t9IOVFUPSOB7VqlpUUc90/57uJE+0M06XpE=",
-   "module": "sha256-0lI9c6u+Lx54cQatTh96zuMKfGI3D4W7TXgnAPD9BwE=",
-   "pom": "sha256-8cK2TcpMcwYnX0QhdnEnQOsCG3ivD4oxbFd75j3rxuc="
-  },
-  "androidx/graphics#graphics-shapes/1.0.1": {
-   "module": "sha256-LX9tVQQimfnE+EeKoJS8QJmjRpAnef8wkf7R38K2L1M=",
-   "pom": "sha256-drUM5mT6RKSxZUIIHgiJkc8xaubnI6pM0BpicZ8aiic="
-  },
   "androidx/interpolator#interpolator/1.0.0": {
    "pom": "sha256-DdwHzDlpn0js2eyJS1gwwPCeIugpWSlO3zchciTIi3s="
   },
@@ -473,168 +469,119 @@
    "module": "sha256-5IekwAfWq/KdAQg8M+KGls1Cz/z3FEidyR6Xw9QsYGA=",
    "pom": "sha256-jwAH1nB0myxwwibXX+ODfGQ14bQANvHrgpB46QRhp+A="
   },
-  "androidx/lifecycle#lifecycle-common-jvm/2.9.0-alpha04": {
-   "module": "sha256-AmQtIX4TBCQGACvqH5bE2k7QRJBHX6d6zjkI7ehBnkM=",
-   "pom": "sha256-QVVy3XACLGomU4Kc2ZDc96SHwewSSc69wNQ5Skeue5s="
+  "androidx/lifecycle#lifecycle-common-jvm/2.9.0-alpha12": {
+   "jar": "sha256-rLRTlzoTYO0Y2EBYDm+Ncdyr+lJ6oehZvtSE20xTNbE=",
+   "module": "sha256-SoVnRBFZR6VI8IGpSwrmnTdeBkGQfF0KsVK/ULocDKE=",
+   "pom": "sha256-qLd50DnK+yOEqlXh6JW+EQi9hbnsLt/zgVD8f7JgKxs="
   },
   "androidx/lifecycle#lifecycle-common/2.8.7": {
    "jar": "sha256-4mxtfQSkkMb9qhQVrJV5en3MdES+Pzqz2ayth9rkkhw=",
    "module": "sha256-DeePwG7lBF1o/H6BwxOio9U6x9En95+byVq/e+SeV2Q=",
    "pom": "sha256-9Vz/SvKIUl1CXEZ43bNrqGRZH18O2huSIFZ8NshRO0k="
   },
-  "androidx/lifecycle#lifecycle-common/2.9.0-alpha04": {
-   "module": "sha256-AkIg6aMNRLsoYXXwvs5OeMNpYycZdDta+eCSRpEen5A=",
-   "pom": "sha256-6ZVZy0XS8qzmiIKE7RKP6XcE5o4F2OAX30NVOqaV7uE="
+  "androidx/lifecycle#lifecycle-common/2.9.0-alpha12": {
+   "module": "sha256-Urura2O78aQfGURT2lfS1alhM1dEobz59B1BumSAD7Q=",
+   "pom": "sha256-Ajl9y0LWcGPuKqaI+H0ec4u8QD2n2HUtQfNj/wqc1oM="
   },
   "androidx/lifecycle#lifecycle-livedata-core-ktx/2.8.7": {
    "module": "sha256-PRiLtiL8uwIdk8wAfTxHfU9AKub1i3/EakQdCrcGeK0=",
    "pom": "sha256-L+CUUbL5uqaNBcClSer9urSh5P69PvpHSraHXY5rJxw="
   },
-  "androidx/lifecycle#lifecycle-livedata-core-ktx/2.9.0-alpha04": {
-   "module": "sha256-48U7IzsxYQqsXd/i5mS7NzmXeRm2h7n02QY/J8fxHNk=",
-   "pom": "sha256-CyoJGZzRlxJ8rxwMu3v+wIJ/XDhmGM8/O4m1G7WYcuc="
-  },
   "androidx/lifecycle#lifecycle-livedata-core/2.8.7": {
    "module": "sha256-sKHafx/jYGDseEfxlyhXokt9sp5s1FFuYsVSAAnYE8I=",
    "pom": "sha256-5eML08Ctu0JGtP6vXTjgs+q25JWxJu6USX90kMo1FWo="
   },
-  "androidx/lifecycle#lifecycle-livedata-core/2.9.0-alpha04": {
-   "module": "sha256-dAmjXXrMFRYzURQukzP9tIVR1qATatzcgRFzpPInVpA=",
-   "pom": "sha256-tTQY33VMakxJE3UMGH/bsbEp7dCnN6XxMDSRt8s4nCM="
-  },
   "androidx/lifecycle#lifecycle-livedata-ktx/2.8.7": {
    "module": "sha256-QZCrI+E7vNbMP10HN7Rfg6QAQQR4Col8/YaX4CQhyJU=",
    "pom": "sha256-kgv4IXw/1fkO03KmqIenBXnDiaHt3qoHiC7389ywPcc="
   },
-  "androidx/lifecycle#lifecycle-livedata-ktx/2.9.0-alpha04": {
-   "module": "sha256-PEYJ1CrQkhpGwtu2Pofqw8l41lvt40sohU1NvbvGhX8=",
-   "pom": "sha256-IcrAlOSOQM0fAeXbfb7Si2nc7D8f3Y9SRha3YFx9f0g="
-  },
   "androidx/lifecycle#lifecycle-livedata/2.8.7": {
    "module": "sha256-1yUWz854vvZU/l30yZudq9GXgMlQUyaKbVtLDdotQyM=",
    "pom": "sha256-0yTLeFE01Bl1dwkRj4biqI88wLIivYwjSV3by3qADKw="
   },
-  "androidx/lifecycle#lifecycle-livedata/2.9.0-alpha04": {
-   "module": "sha256-IqGUkqlb0emZz/lpJ1E1wARyQk1yhbEyvyN0+1RZBTw=",
-   "pom": "sha256-jDGSeQoRzEUUE1/yikzqlD/VPqywRRRd6F3RFZqYo3o="
-  },
   "androidx/lifecycle#lifecycle-process/2.8.7": {
    "module": "sha256-mKHAjBDP1L2qienCVqm5bAnN1bz7sDqSYIF6bYnMI3g=",
    "pom": "sha256-gbo66f/iWUvyGjXhgctTzns5bzV/fDy/++j906IzAzk="
   },
-  "androidx/lifecycle#lifecycle-process/2.9.0-alpha04": {
-   "module": "sha256-9M19aKSexrC3kr91S750kvqdsue+VNd/+mKxQqgrVTY=",
-   "pom": "sha256-P3jk00NyyppaHojts+0USLwT4jIocJ2c84X+Epj2uXc="
-  },
   "androidx/lifecycle#lifecycle-runtime-android/2.8.7": {
    "module": "sha256-TRs4gcmNQpNMuNXefIqeEgSVSaUUdxhkfXvmym2VjEY=",
    "pom": "sha256-KMsZDeh94F08Gk92dNH0WLerk151z4O6KLFTm1+pPBo="
   },
-  "androidx/lifecycle#lifecycle-runtime-android/2.9.0-alpha04": {
-   "module": "sha256-z1FYgf8/o0031jpo7YynehSWLn5BJgmLfcD29GLd6As=",
-   "pom": "sha256-9VWOI7iuaPqle+sBQD4Nz0qHAw2bAoxSZpa+V9euGhs="
-  },
   "androidx/lifecycle#lifecycle-runtime-compose-android/2.8.7": {
    "module": "sha256-wCShZpTItcQeyO8O3iNl62Evij2iUBf98v80MCnzOQI=",
    "pom": "sha256-DMi8bSk7qjYAj3HfaNrMZWx2D/6y8CsxNKY23LlHBeU="
   },
-  "androidx/lifecycle#lifecycle-runtime-compose-android/2.9.0-alpha04": {
-   "module": "sha256-SbrokjKmYcgwynw2Miiw52/ABxaRMXJGKSYHy6f4FAY=",
-   "pom": "sha256-SvM/lffx//Kannr9fuObs8+bU3VT6kNLSekgUKMTcbs="
-  },
   "androidx/lifecycle#lifecycle-runtime-compose-jvmstubs/2.8.7": {
    "jar": "sha256-+P5MfIt9nJzBfmA5L2T2FZD4WJU/WSNzqwyN3VrRGmg=",
    "module": "sha256-5u7rnaQ7LvUAAI6coqmTMwDFfR0KoFyPO9MRMajSo1s=",
    "pom": "sha256-iP5IfROOI3S8g8ZOBZyG3dG49V/45/7pHypoF9o7ot8="
   },
+  "androidx/lifecycle#lifecycle-runtime-compose-jvmstubs/2.9.0-alpha12": {
+   "jar": "sha256-EBljuVn6v0c9MItPcL7fHrVcFkV2Yrts0a4m6fHnCjQ=",
+   "module": "sha256-cUCr4ZJtYNJy2/QjL0IEI6qupu2haZViYBVadLRtpf8=",
+   "pom": "sha256-LWdjGi7GUXuM3Iqxgf6mYr5K8r0JwrxJ8ZdwOcndjBo="
+  },
   "androidx/lifecycle#lifecycle-runtime-compose/2.8.7": {
    "jar": "sha256-u1SJyb9WG3rdz/QXmxD5WbPUQaoPuuXC0kqQZZE/ohI=",
    "module": "sha256-zJiohJ2B2rMGS8n/hx5D6RtI4Lp9Uh98mbomr+wlZXw=",
    "pom": "sha256-zskvxmBNjuu5WJpsEdS75jYigPY62/hqns3GzD0UO6s="
   },
-  "androidx/lifecycle#lifecycle-runtime-compose/2.9.0-alpha04": {
-   "module": "sha256-UJOPAnvvFd++rrjF9eeWIBMpodiIIoJhwe1qyEoP9/g=",
-   "pom": "sha256-BQYeH2bI6SqUg92AKVi1igwM9ooyT+O49Xm2oI0yYns="
+  "androidx/lifecycle#lifecycle-runtime-compose/2.9.0-alpha12": {
+   "module": "sha256-4sCCJKLO5LG/4ouRCUmJPPuRygLRt94axVbMF5MEsiA=",
+   "pom": "sha256-LlQa43O3FqHnfR4eqpf4UtIhF2+wpTQPssShKr68mx8="
   },
   "androidx/lifecycle#lifecycle-runtime-desktop/2.8.7": {
    "jar": "sha256-EL/lO7J1L5Z3UaUQLNt4Xu6lTh1N9r3oj7D1CwpJFWw=",
    "module": "sha256-1Av71SuALGpa8GMW9goihG5ljRLXw/xe+lqorJ1LAvo=",
    "pom": "sha256-zvqomZ96sPTkSmm+lCK7LxJPBqYmZjQ+uus3fjCLlw4="
   },
+  "androidx/lifecycle#lifecycle-runtime-desktop/2.9.0-alpha12": {
+   "jar": "sha256-c54I5HdGbNhxhLvRfEkLPrgdBN0X/otowLVJpFnlg+o=",
+   "module": "sha256-WDFVkVLseC4+StGw9OHn0ZJZm56T+P/EuckkeTsBjzo=",
+   "pom": "sha256-d/gdJixjmI83bbqIzF/709vkGQbd30PSN2M/yhaxXQE="
+  },
   "androidx/lifecycle#lifecycle-runtime-ktx-android/2.8.7": {
    "module": "sha256-rcYVIeiU8WO+7jrtyMTA37WZFmO4jqHqd5j6yVaU4X0=",
    "pom": "sha256-Htpm9jgGDNOY5EiW+TTCc/ADuejtNplc/fPrEx8HI2U="
   },
-  "androidx/lifecycle#lifecycle-runtime-ktx-android/2.9.0-alpha04": {
-   "module": "sha256-D2mjiaYhJw0xTZufXGsY5wv7cf15FMydHy+9c2J9Rd0=",
-   "pom": "sha256-H1MhbtPzee2oghjN2rKSbFQh1ddHeB91LTN7JZXwNaY="
-  },
   "androidx/lifecycle#lifecycle-runtime-ktx/2.8.7": {
    "module": "sha256-Ccbc8P7irWnFI9tsKjQxaKjZ6dJ3Q8+Etpx1e3/KskM=",
    "pom": "sha256-sONluppAXk2pi58FCLmRzXb01aaCKQhHJMUFDied/BI="
   },
-  "androidx/lifecycle#lifecycle-runtime-ktx/2.9.0-alpha04": {
-   "module": "sha256-5IxXHfgtIalu9KU12H/MMNZOOBp3i01GQ+RWmF02D5w=",
-   "pom": "sha256-y31SPDcgqwxruGwzS65SZ0JpEOIl9+totzzWWgm5+Mo="
-  },
   "androidx/lifecycle#lifecycle-runtime/2.8.7": {
    "jar": "sha256-TueEUw5VB1QjA5XU9PVoF8n8vAjbTWRed0QfPdgsVrU=",
    "module": "sha256-ywDly5KDt1lI3MDScjT7bXKoDDTct7O41JMYXkMWv4U=",
    "pom": "sha256-YeEGnpk4pBTWv4OmwIjIpDaKJ6sjjmLvuN5E6dbqMfo="
   },
-  "androidx/lifecycle#lifecycle-runtime/2.9.0-alpha04": {
-   "module": "sha256-alImS/180kp21B2SLaGHOLZ6VpZqhgTjQlcJ5Vt3TwI=",
-   "pom": "sha256-K4nAaXQO2Y9bEpH7wYcvXVgLhBgRxESgDWGvRaDlW+E="
+  "androidx/lifecycle#lifecycle-runtime/2.9.0-alpha12": {
+   "module": "sha256-44eHGhJOoilQpIfkBw/NIhXLrW3FxdNPHHSACgDmcC0=",
+   "pom": "sha256-rLPl/9rI/AasVLFmvv0O3YHHKwzwLdOMItFIdLVkHD4="
   },
   "androidx/lifecycle#lifecycle-viewmodel-android/2.8.7": {
    "module": "sha256-sEmUzmfWmZQ4MW/0Gy3bhGE6ZLj4E5nvMHSJWtgQZdw=",
    "pom": "sha256-s3waQR7rmHfw8leD0eyuz1ZWuEQsVEU4gEbmmqznxrA="
   },
-  "androidx/lifecycle#lifecycle-viewmodel-android/2.9.0-alpha04": {
-   "module": "sha256-+pybRltM1+MAB1fbSha6M2FwGePvTRDsOFgL3tlghdw=",
-   "pom": "sha256-2kDf31KeSI9vLQDX0ZP7rfUph6OPhb3fzSBKXCg80gg="
-  },
   "androidx/lifecycle#lifecycle-viewmodel-compose-android/2.8.7": {
    "module": "sha256-AysPqJLMBM7TnExfDHPloBSNoIR79L+3b8J14UPUjog=",
    "pom": "sha256-TZIH05CtwnAzrm/o5nQefQ+DH4EQaIHf51o1y47mmAQ="
   },
-  "androidx/lifecycle#lifecycle-viewmodel-compose-android/2.9.0-alpha04": {
-   "module": "sha256-nFCcchPO3Q+Cb7AY33cR5KCzdLGiRL2ZYnFIPYD4M8o=",
-   "pom": "sha256-8jPVOefgP3oKclFen2Bxm1ddN2+44dllpqFPXSlCvk0="
-  },
   "androidx/lifecycle#lifecycle-viewmodel-compose/2.8.7": {
    "module": "sha256-BRqR7t2IwYtSLEt7VA+TYQhe9EbyIjyhZYnZjtYmrHg=",
    "pom": "sha256-7hQf0QJPhZOnqeLt7Ba8E50vj1X+/e4xSyVvBWLlq1w="
   },
-  "androidx/lifecycle#lifecycle-viewmodel-compose/2.9.0-alpha04": {
-   "module": "sha256-IzL/4slhPnJbdY+4zKmnj/isB7I6MmRIHik7jjcXLic=",
-   "pom": "sha256-CvsQjZEfg2xgtaN1zOeUR8E87z/cVMrSzze9xwxVPnE="
-  },
-  "androidx/lifecycle#lifecycle-viewmodel-desktop/2.8.7": {
-   "jar": "sha256-IewOd9wC7Q1r/m88un9D4lQARG2J3thWjuFlQ34MGSI=",
-   "module": "sha256-WA2ZXD2wdDeY8sFz5jzxnIDUpxmZwgOaR2a2x8cQbWQ=",
-   "pom": "sha256-ohtgR3xEXNBIpmJuD2goSip9TJ0SEBATb07N8FqOa5E="
+  "androidx/lifecycle#lifecycle-viewmodel-desktop/2.9.0-alpha12": {
+   "jar": "sha256-YlRQnpbZk97ea1aK98wzNV4/JSg9jRDBjEQl5EX6+48=",
+   "module": "sha256-cK32L8Dhmfp7BeRo4VsUfWmvThEKTyQzskardYXHOrQ=",
+   "pom": "sha256-0RqwhcrDRN0KR39rgw1Ws0HLI9pnOZnc6Jbm3wxDkyY="
   },
   "androidx/lifecycle#lifecycle-viewmodel-ktx/2.8.7": {
    "module": "sha256-qZ49Ahjukr2o9cHr8l1IMrMB71gQYE4uluS2B+v2p/U=",
    "pom": "sha256-kzgneQTN8EjY8dNZ+uVTejUMZPDeFrcf+k4gpCPIp8I="
   },
-  "androidx/lifecycle#lifecycle-viewmodel-ktx/2.9.0-alpha04": {
-   "module": "sha256-m+3KtrPpNhuwowNvYuNmKMpQ5QkmYG/sk9/PVAl4nd0=",
-   "pom": "sha256-SfWG2tf9yD0F8IlI/4u+F79LfS/zDxBlBUAab4wU1yg="
-  },
-  "androidx/lifecycle#lifecycle-viewmodel-savedstate-android/2.9.0-alpha04": {
-   "module": "sha256-1Dfg+pQrb4EW3xbZsxAXcS73fmrA+uQ3WtZx7Ix6ESM=",
-   "pom": "sha256-F406nEIYx9tOURT9EurHJ9MsWjyk4Kej0uGo6P89Wg4="
-  },
   "androidx/lifecycle#lifecycle-viewmodel-savedstate/2.8.7": {
    "module": "sha256-urIsBn8lV3pqwzToaCQUgYBz6fRFA40ZA5yQ+HFvv20=",
    "pom": "sha256-m5HFWPwxzZpBgaQQ3bk2g1nLAjYqUK9koaMKEsPVwak="
   },
-  "androidx/lifecycle#lifecycle-viewmodel-savedstate/2.9.0-alpha04": {
-   "module": "sha256-4QuG0qoi0EcBf5CA3fG4eZ8kTUU2P1i2p50K0S0PaSE=",
-   "pom": "sha256-5OLxuZ6VmcyKvoa9tch7xHzY5lful7PPSCagZMA/m1A="
-  },
   "androidx/lifecycle#lifecycle-viewmodel/2.6.1": {
    "module": "sha256-K0BvrqXBLyuN9LemCTH4RmSPLh9NeDYeGY0RhPGaR5c=",
    "pom": "sha256-3C6OZdtT0hZZon7ZO5Zt7jNsHC6OhyhhZ3OJqZuLkTQ="
@@ -643,9 +590,9 @@
    "module": "sha256-8dgh/BgDbdIMwh/74C9UcSC/AFHgaunhl3FAITyTQ3I=",
    "pom": "sha256-7h37GDtTqmIzrVLtp6dU9y2Vptttyi85FEoWDetBlfs="
   },
-  "androidx/lifecycle#lifecycle-viewmodel/2.9.0-alpha04": {
-   "module": "sha256-+SMz7aeExU3BFyGN+iAw0s1+h1ThVzfRFR/4rl2qESA=",
-   "pom": "sha256-nxfl5lSJEA7bVPScQRnmZPMySdKLOOne790P2Snc1bM="
+  "androidx/lifecycle#lifecycle-viewmodel/2.9.0-alpha12": {
+   "module": "sha256-S7/CcUYsCG8jeRsBilEmCq/3AEQ88D/K+8uDtp/fweU=",
+   "pom": "sha256-27Z1BuqPNbpfSD7AbY8krfR7fLPTun7izPGnMZScN7s="
   },
   "androidx/loader#loader/1.0.0": {
    "pom": "sha256-yXjVUICLR0NKpJpjFkEQpQtVsLzGFgqTouN9URDfjF4="
@@ -673,16 +620,25 @@
    "module": "sha256-wejvS8QLU9mAgZOcLShN73ikAbJUmavKCvxzunyVVsg=",
    "pom": "sha256-glLQkXf5SkAQ9I9pkAT5Lsvi8DH01nUZRlU6NWhRy34="
   },
+  "androidx/performance#performance-annotation-jvm/1.0.0-alpha01": {
+   "jar": "sha256-jQDt0rDtNUMQF6pZlzl+HdFA1FR/VUYs0YoMYsgX6Ec=",
+   "module": "sha256-lUXtqn9grdo4UabgVusT23S30C7mkk/Ec9cYtcTlSvI=",
+   "pom": "sha256-OUJQciGu1ry4UH6wtx4t4AbCapD6Pwz1Xvk/c5/OQAQ="
+  },
+  "androidx/performance#performance-annotation/1.0.0-alpha01": {
+   "module": "sha256-p+/urPLRetxNBttusv/ZkRf/UllUPqjH1vLzbWLawTw=",
+   "pom": "sha256-2iS/vOWDd2juWR/jxTs3X9GFbeXMYPX9OTDffLANuWM="
+  },
   "androidx/print#print/1.0.0": {
    "pom": "sha256-YkgsBZSEG+4ku5lqu2y3syCmo7d9yp8KC6T+O+VTCqc="
   },
-  "androidx/privacysandbox/ads#ads-adservices-java/1.0.0-beta05": {
-   "module": "sha256-vmbDkKy0AHyQiSLrvbwBYMUa3n9TLuf5TzZEEdy5fTQ=",
-   "pom": "sha256-vK9xf9bwhHtuJTXYxUUgtzfqaE2L42Y5HuiJj9YhFgQ="
+  "androidx/privacysandbox/ads#ads-adservices-java/1.1.0-beta11": {
+   "module": "sha256-03G8dxIqo0c8VFfthEAgg9DIYw6pwmAIpg5N9yDnKws=",
+   "pom": "sha256-yBuwC5Fd7wzB42PzuDNuI2DqtY/slVSqx8BmYIQAYyM="
   },
-  "androidx/privacysandbox/ads#ads-adservices/1.0.0-beta05": {
-   "module": "sha256-+zlsWwe1d5qQ0kC9H2hm+B+ANhnjgTku0ZxxzeWjtw4=",
-   "pom": "sha256-pLWsZsp+eXmLWodQv0wst1w49OU561YWT8m5wxPb354="
+  "androidx/privacysandbox/ads#ads-adservices/1.1.0-beta11": {
+   "module": "sha256-wgDAMZiy6LC6vNtkb6+Z8KYHPhZBSTixRmqLe/g+ybk=",
+   "pom": "sha256-acrLt6A5KyRukUbN+0VZgpbz3Z3Z5OhZ/1Hu+PU853g="
   },
   "androidx/profileinstaller#profileinstaller/1.4.1": {
    "module": "sha256-bxHPZeS/hESZXMc+WqP4GwgtZucgwFkrxfyA0/c4UPc=",
@@ -700,26 +656,14 @@
    "module": "sha256-go5L6tG41C/xfEHnRUETPcYalZuWjzwqIiHCSz2sbDs=",
    "pom": "sha256-DkFQcz2QNGiUPxfdnOtOgosmMSlm4uE1R6Djqs0EKZ4="
   },
-  "androidx/savedstate#savedstate-android/1.3.0-alpha02": {
-   "module": "sha256-CExmuMwqdgiBDvJrB8/4MGw/oxFZlYFd/C1SQBwW+sY=",
-   "pom": "sha256-fSxtEEAwR2q6rtv2pRKJhkTBgzEvt4I6gIyt6qDmNJ0="
-  },
   "androidx/savedstate#savedstate-ktx/1.2.1": {
    "module": "sha256-lDWRhLK6UcD0mKK5BV03s3IjHvm8xUpJcqyZ8DA6//E=",
    "pom": "sha256-0JVTIR9nA7Ga79YI1gB8dxMtJ6KBVWqOaJ2Sdk7CfTs="
   },
-  "androidx/savedstate#savedstate-ktx/1.3.0-alpha02": {
-   "module": "sha256-SEH0sKRs191KHON8KgVszXk/Py9zOERMveXFNsy6ia8=",
-   "pom": "sha256-YXy9NYH3yQo6hsyCxNMHkTibPKtnHG0VbFtjTc9RbX0="
-  },
   "androidx/savedstate#savedstate/1.2.1": {
    "module": "sha256-W7ZW/HYNnjmWtTUWDLtBBgM8n3NukInm706wxml4UGY=",
    "pom": "sha256-DTO8KF3x4S8ieA8WJKbws46iphgbCVXsZkHK9iDFDL8="
   },
-  "androidx/savedstate#savedstate/1.3.0-alpha02": {
-   "module": "sha256-rWQhHOt7ABkgF/iwcDqRSBT1Z8Oa15OkpWAZ7QhOFHI=",
-   "pom": "sha256-o2kvHifjik2QZFyAXVt6YjubDmfqBdpzmfnhpZ4fV1E="
-  },
   "androidx/security#security-crypto-ktx/1.1.0-alpha06": {
    "module": "sha256-FrNIdjK2LrVrWaDh3W6OjpITi/TnBWHDhkvvAcE8Zk8=",
    "pom": "sha256-rxbU+p5jsHB3DYa0xDmISgohmPNuI2OkaxvCe9clx+k="
@@ -764,16 +708,16 @@
    "module": "sha256-RlwbR1AJLr8LAx4G7P2AEffhWs6NzLHkxH1An3e+y6A=",
    "pom": "sha256-GuzFFWca/IS1/1so1Yle+0Q93atJ3VzHQAl2oc/FEMk="
   },
-  "com/android#signflinger/8.8.1": {
+  "com/android#signflinger/8.9.0": {
    "jar": "sha256-wdyixoNjTuGilCmPnHF5V4r2qG4IC9xA+WGRW8XIFC8=",
-   "pom": "sha256-n4nhhmn7LokUhm+ppALCtmLo+3gcj7Lym4PobsjGIzQ="
+   "pom": "sha256-OArWAwUBXDyJNXyg5KP0IYJDDhbLJ8xlWqO4dcLR0Tg="
   },
-  "com/android#zipflinger/8.8.1": {
+  "com/android#zipflinger/8.9.0": {
    "jar": "sha256-gd1IVhilCaMjWSm56xMJHYhEUmYd5s5aRcw4scVVQhw=",
-   "pom": "sha256-c5VG1n7zdW97C5tAC72BHMBfrUrg1v3dnTj3uhcRCPQ="
+   "pom": "sha256-7M2Xia49nB0UbC3cS8i3NXuNSShFgFNgWzV+U4cdq/Y="
   },
-  "com/android/application#com.android.application.gradle.plugin/8.8.1": {
-   "pom": "sha256-CliYTHhDBYZ1mGLwXOqPJ9JFrjnJfFlPx1mOYjbX3XE="
+  "com/android/application#com.android.application.gradle.plugin/8.9.0": {
+   "pom": "sha256-yIAhFucxoWxee2Qu5nXveRXXHRMrW0qn9K2fHXXBOtU="
   },
   "com/android/billingclient#billing-ktx/7.1.1": {
    "pom": "sha256-PMPwTqj+PMOAi75eG0Y/3jQzM1RDOqeRERHQzK6Dt9g="
@@ -781,112 +725,112 @@
   "com/android/billingclient#billing/7.1.1": {
    "pom": "sha256-S+5D2uFUS1LoqOUCefEyBPcrve1/ECdDCbG4ekhLdgU="
   },
-  "com/android/databinding#baseLibrary/8.8.1": {
+  "com/android/databinding#baseLibrary/8.9.0": {
    "jar": "sha256-eUETcJ2rIbBsJis3lec8twj7rK5hcV80Nh4a9iN6GHA=",
-   "pom": "sha256-htQ90M3utjBbuoJIrUjb71KSq2W5oDT2uRfyL8JrEOk="
+   "pom": "sha256-Outegna+u7vlksnsxP+7NEOjoT8wpUlxW4so/MdxTU4="
   },
-  "com/android/library#com.android.library.gradle.plugin/8.8.1": {
-   "pom": "sha256-+kxrsl+2dqoGw3aKX3HNOPK52HThTCKZU/hS+dVH7QI="
+  "com/android/library#com.android.library.gradle.plugin/8.9.0": {
+   "pom": "sha256-LO/qhCQCifN2mhPkE+wtYzF4FQdYX7c1895pmy9wgLM="
   },
-  "com/android/test#com.android.test.gradle.plugin/8.8.1": {
-   "pom": "sha256-bBKhlc5UQhqmgfTwmi5lCffoUtbiM+NN6fZtOasdQ98="
+  "com/android/test#com.android.test.gradle.plugin/8.9.0": {
+   "pom": "sha256-1BGItdh00Aruj3k2EdZ0jmVsYw3PXP4nnCx8PAsQDV0="
   },
-  "com/android/tools#annotations/31.8.1": {
+  "com/android/tools#annotations/31.9.0": {
    "jar": "sha256-slmV+nsiDTX7uOMl3wcfgpFpG/uv+XNMmOOPRewqc+4=",
-   "pom": "sha256-LU47Mrn/Y9O5RoiHlL4sYSflkABHnTCNHl5MFcMtj7Y="
+   "pom": "sha256-1lm29d39Js3zrBt56OnRDhgQBsT4pgswl1BllfFPFm4="
   },
-  "com/android/tools#common/31.8.1": {
-   "jar": "sha256-SIUQH5eSd8VDbCNQ6Sr8Xu8FzzzOI1Ytg9hC8dpUhRQ=",
-   "pom": "sha256-fSY2Q0AblhtCAdbsfPCfmjJOp1FiqmSUfY4XGK7EuHE="
+  "com/android/tools#common/31.9.0": {
+   "jar": "sha256-gtjsWgopvFCLNssG7JKGjnwRaNmHH3qKGMo+B/Ue2sw=",
+   "pom": "sha256-b/K3iMMikVa2jwBZ9lV1MsYQS7q8qUQv6EpSzI8uQ/g="
   },
-  "com/android/tools#dvlib/31.8.1": {
+  "com/android/tools#dvlib/31.9.0": {
    "jar": "sha256-488/3JR3iN7o1bqnbLcqZlcRdLxHQe3w47q5enypDhs=",
-   "pom": "sha256-tgP4rVH0+q5CbsPv7cdcycfLUTDmmkRpAe2dICXWIDU="
+   "pom": "sha256-CNvG6FmckgHuzqW2JUD7CcJs33xzrmCSn2hT+i0yo5U="
   },
-  "com/android/tools#repository/31.8.1": {
-   "jar": "sha256-+TdsaBL4d2qGW16agXfFDCe/wD2+KcJuRq0pdjlsyFY=",
-   "pom": "sha256-cDMcze+J7TK+ajk3Aihg4baQgPItGow7bNvuqZMAa/s="
+  "com/android/tools#repository/31.9.0": {
+   "jar": "sha256-7nMxExttgNyD6n14+2YAhHMAcz8pZNGIYXCcTSMHXgg=",
+   "pom": "sha256-2oHRlmCOe6YQgl3mHFecZQ45lLfhJzWING7bgGi1NDg="
   },
-  "com/android/tools#sdk-common/31.8.1": {
-   "jar": "sha256-u/y8yx1jIkonBLFSGosCk8ahzd7TkgVyv6rJoCGm3oY=",
-   "pom": "sha256-ppxp9OEw19URD4pbLNKc52hz4sBUMyM/TAI8flpCfTM="
+  "com/android/tools#sdk-common/31.9.0": {
+   "jar": "sha256-iUOli2esf7GgMh56Uqh8+q7CSNORJTbD1yio3Acf/yQ=",
+   "pom": "sha256-aQwKh2BdEsYDLG1YMwRPsIqtCvFk2MDbZCUWAqpxR/c="
   },
-  "com/android/tools#sdklib/31.8.1": {
-   "jar": "sha256-jHONPAqkB/RG+R0wwPTJSJ/KoMadr0WeMvCTHZaKm/4=",
-   "pom": "sha256-AbMZC6Ge1vNBXEI/mDSxwgn+cJmmWqnK5v/O0O0unVY="
+  "com/android/tools#sdklib/31.9.0": {
+   "jar": "sha256-/wfK66t+WLLqQWlntCJ2LPoB6EXEe1IV741St2XO/w4=",
+   "pom": "sha256-bPQH7vtUCy2MJEIOv8fkCMgmoUOe3PYLUtdpJJg9oj4="
   },
-  "com/android/tools/analytics-library#crash/31.8.1": {
+  "com/android/tools/analytics-library#crash/31.9.0": {
    "jar": "sha256-zKl6wpoTKb0xCj6DK25X9GIn5QGqUpwApj3yF8XX30E=",
-   "pom": "sha256-HemOXqdcguTga+ef0FO9kfSDazsDwS+kiB7m0D0u724="
+   "pom": "sha256-NJfpcT8OdJRA4xwfy+X3kYHLNNNUpiW9XJgvHvkFuNE="
   },
-  "com/android/tools/analytics-library#protos/31.8.1": {
-   "jar": "sha256-ecd+mendqcNfUT784zsgPDzQrmoS4vhVmnG18teHjto=",
-   "pom": "sha256-PTIER3XhWAGTIxzMJVesCZdAxwFQ4QBA/ffqN3MgxfA="
+  "com/android/tools/analytics-library#protos/31.9.0": {
+   "jar": "sha256-3SDU5HyokLfDUvb3PIfCLxTCGAg/Hl662cAT6Lp+SvA=",
+   "pom": "sha256-rpehw5Ck1tcJuOAi7ZrXXmB3A/8uTyyexNlr4zgFIMY="
   },
-  "com/android/tools/analytics-library#shared/31.8.1": {
-   "jar": "sha256-m0c1kibJs0NqxPySEyHBBxjdGFTLqld1+6+UM/8saWA=",
-   "pom": "sha256-iqh2I/lZ7+41lcYEqSma2z2+2owceKR8WkbUYpdFXf0="
+  "com/android/tools/analytics-library#shared/31.9.0": {
+   "jar": "sha256-ONP9oaxMsPiXSkho2hNhoDz6uTDlLlcp2Zut5AOCRZw=",
+   "pom": "sha256-irlkPRHruRROGBkR/a3cyvxIXhvaPgamsh3xTvtt+J8="
   },
-  "com/android/tools/analytics-library#tracker/31.8.1": {
-   "jar": "sha256-B9blp3ExfmHuyzprbjYdCD9+0DsGpYohDPq9E97Z7rs=",
-   "pom": "sha256-fwSEUuVatP2amKZ71Y+FKy26Ci37hNoiv+KGegNURuA="
+  "com/android/tools/analytics-library#tracker/31.9.0": {
+   "jar": "sha256-D8VeTSFfSwIdiBFyrO+CRkBh2WLf67EToFQNxwRZKOU=",
+   "pom": "sha256-VU24JvzmQkt3jR2/AxJz2RGd8/Lu5erz/+xqv/ekq2M="
   },
-  "com/android/tools/build#aapt2-proto/8.8.1-12006047": {
-   "jar": "sha256-8UkoNHKMlTAK2NTrsOXwM/MTkXO5W4YudjAr0aIq3xc=",
-   "module": "sha256-XrSrzCwjSXZi0Di4iDEgE7qyFpK/a2n89X2YQT/4aaU=",
-   "pom": "sha256-smF34R3m2gbr77iReithk+hMxpr7Od5mz5fEo0ekNZM="
+  "com/android/tools/build#aapt2-proto/8.9.0-12782657": {
+   "jar": "sha256-bH1rTVZg3PRQNcUQWKllGKGJ4WqDiNJVQ7oNTOuZCZY=",
+   "module": "sha256-h81c1fabbzVo8bgykVeutH3GF0MAmBosdiWJqelxS7g=",
+   "pom": "sha256-zQMrmtdLE+PcK7DYvxLz4nL0bierVHtb8zNKRTpP0Z8="
   },
-  "com/android/tools/build#aaptcompiler/8.8.1": {
-   "jar": "sha256-vspUz18h8AfcMpPeYzuE0hWl8RIw7sGy1XxCAjQv7Cs=",
-   "module": "sha256-OO/1nfnakIcfUOglNhVoOXtIC+N1Vvu6fZGVoL3bxuI=",
-   "pom": "sha256-rLeV7mwCjdiGtf4itS8yYD0SpEj3+fS9dSqpyrARJdA="
+  "com/android/tools/build#aaptcompiler/8.9.0": {
+   "jar": "sha256-WZqTteJPVTS4uGw0LJdfWhqzwGXbr14XdLt+K1CKi44=",
+   "module": "sha256-HXDKvwOFqrqDqLMnLfFg5VVqW/drMJYzVEXNSjoXH1I=",
+   "pom": "sha256-9dj7d/7+jbJCyI0/qqiuiC23WaE2loXK/5U2rcQz4uQ="
   },
-  "com/android/tools/build#apksig/8.8.1": {
+  "com/android/tools/build#apksig/8.9.0": {
    "jar": "sha256-wHDtE5RinXRkGqCQb2Cy/6Hud+Y2ah+TQ39ZcXsa64k=",
-   "pom": "sha256-DB8/nVm2GGFxBmuyBtahvL5PAAIk6UhresyxUao0NEo="
+   "pom": "sha256-YOpSVOYreNiJIIQx4rnES5nkDjNaPCvly17Nyq9Amf4="
   },
-  "com/android/tools/build#apkzlib/8.8.1": {
+  "com/android/tools/build#apkzlib/8.9.0": {
    "jar": "sha256-HBpn1vTxhkJ6wWbrqg3YZ/WV1RRPySUlKwX/udGhVrc=",
-   "pom": "sha256-d6KzOH81Fi63zPjFeOyJ4vEmoOyvNGabD94ZfA03eoA="
+   "pom": "sha256-3s260DdmUPlwoGRd2XqXbvdKL7musJMj2g4OyCum/B0="
   },
-  "com/android/tools/build#builder-model/8.8.1": {
-   "jar": "sha256-wxPCjPetHNqvsuMUuaTsEuPZgmyqyGJ1apBhGyT3AdE=",
-   "module": "sha256-OiSgJD95dlH5TUBRrNyn4C4W6KvLq+hHjAb/uajDzu4=",
-   "pom": "sha256-AxogkMKLxWKPub6fq11gAriEo0jzla28O8zC+cRrC6o="
+  "com/android/tools/build#builder-model/8.9.0": {
+   "jar": "sha256-hAAQG8t7r5FKcIM9m/D+qw3ry4Vy+xlJR2rYCeJB6U0=",
+   "module": "sha256-M1heJSTscajjusDoRbylBsqnpTRwNGgTuDqfAjqvAKI=",
+   "pom": "sha256-8K0lUh30lhjlxeiiGiUfyw05vUI75dVeyyVXUSaQ7W8="
   },
-  "com/android/tools/build#builder-test-api/8.8.1": {
-   "jar": "sha256-md561uGRuccpu1Qn1UrKN4OJgQwk/RjXlKc9CXFYYrY=",
-   "module": "sha256-NI+U+FNExVi4EeY+cxkU+fiI/tAXR9JO0JsEy7ltnpY=",
-   "pom": "sha256-1ErCXyDS7IRND+ErmXFzpJnr1xW59oMMOCESjbScOqE="
+  "com/android/tools/build#builder-test-api/8.9.0": {
+   "jar": "sha256-HVFwacb2Yhck5LikKzrZqe7FxXzI/igvMoL/pIkGUkU=",
+   "module": "sha256-p1RxLZui/gEXOw8w8xcJRu/TCjbii7RKRH5P5WqUrTI=",
+   "pom": "sha256-uZzNs4E0vJ6OZyAOlmENeQPgz6bGqCySVy0SB+7W/wI="
   },
-  "com/android/tools/build#builder/8.8.1": {
-   "jar": "sha256-xwLUUgnnVJNqPV+kglGejoEeAbNZ5iTSByGKIEPNS7Y=",
-   "module": "sha256-ebBJ2wvjbVb4tRjXHydgwmQat/xBezYj9qElArRfuU4=",
-   "pom": "sha256-n9INrV5C5Gq9MUYVkMntI6Nre6GZORCTZMKPjNwolb0="
+  "com/android/tools/build#builder/8.9.0": {
+   "jar": "sha256-jRm0fB16vj5NbJiynXe39fm61FuPyjUE1gziHlAlbcY=",
+   "module": "sha256-Ss8I22YhkLNCXx90k5gFeqS4Yy9zKa0BgZfj5AugjhE=",
+   "pom": "sha256-qrSBX8+ssn/MS0k/lMgAhgG6joSSyg3/boo5AyFUYI8="
   },
   "com/android/tools/build#bundletool/1.17.2": {
    "jar": "sha256-FmhVy4HhDyMoopMQBvSAH0Itj03l1xfsD38W/CBJoIk=",
    "pom": "sha256-80LQa1GA5uq6B2oqGKjn/Waum18EiWSvtu9CoCP6N1I="
   },
-  "com/android/tools/build#gradle-api/8.8.1": {
-   "jar": "sha256-t96pHWDcIBQH4bcF1xostLYaHYVodlyjN/mIVtE4N0o=",
-   "module": "sha256-U0FKGk90cpQ6pIxbEB4oJxjvuwvXHIInSooxKg4RP1M=",
-   "pom": "sha256-NciecI+JhPdot/asP5ac4eE/U7Qw/zpNCzmwyOmMCrc="
+  "com/android/tools/build#gradle-api/8.9.0": {
+   "jar": "sha256-3vB6dYms2aQMZeKJ0HiMDq7in+SJaDB+1wIJWWQf5Uc=",
+   "module": "sha256-5vToCMTPEZeKRhBGXL6LZeqA5aky3rQI3tgzgADVc7Q=",
+   "pom": "sha256-0nZfzn12nk9Oy6qniVpsRozt5/VIDawIyxvycwl0Ff4="
   },
-  "com/android/tools/build#gradle-settings-api/8.8.1": {
-   "jar": "sha256-cLUGWYkDeh1ZN33jainPvxbUiYgas5GuH+r/tl8kJbo=",
-   "module": "sha256-XGbZ2WN//FsRb/5Gh4f2MSiobvRJT7pOY7Q1nrpHCIE=",
-   "pom": "sha256-IDrPuex0NFDAjQN9GaF+UV3UjhYYmiMBxPEsOTthAkc="
+  "com/android/tools/build#gradle-settings-api/8.9.0": {
+   "jar": "sha256-gkPagLzlo8VaKWCkWYy6jEWkxbQ6XT0ZlUwEeSDDbGc=",
+   "module": "sha256-ZkcvrnRdHYO7Z0TkFuPSLOpy6w60Bar7/Y+F63GWKa8=",
+   "pom": "sha256-7IYqkJ2/xFQGB4FpeLz2FLsTkRdKMz3r88QhCp5AWBQ="
   },
-  "com/android/tools/build#gradle/8.8.1": {
-   "jar": "sha256-saBLIs2Gt8jnLq1Xm0Pg4vHqj2ZteqVGwGJy7gx31BE=",
-   "module": "sha256-/nMexZxNlAJnum3O8crNsN/L4IYVY2YYNSAeO5gaPGQ=",
-   "pom": "sha256-GE6RX+XBg9MhulLA6nQQ2xweC7CacGFx6txt2z1xFG0="
+  "com/android/tools/build#gradle/8.9.0": {
+   "jar": "sha256-ViIxHRZ1dzF0KewFemJrGR5yFGCmrqXiJggSchBSyBs=",
+   "module": "sha256-ViEsbKqHCBfQtknBh1BnpIfVyrWS51/5INNqPXT1xrk=",
+   "pom": "sha256-/nnw2EcpbSW0SrcxKjZo+cjvdXruBNC0raqbuGiG4EQ="
   },
-  "com/android/tools/build#manifest-merger/31.8.1": {
-   "jar": "sha256-WR6ZdakfXo6BhqYB+ZKu+50GpfJx7XPRjy/jwcTXhJc=",
-   "module": "sha256-xvDfUicEX/YTB/50mt15fQjQ01ww9fUlI8+qhJy6CWo=",
-   "pom": "sha256-P7u+acntYnKjtGP4llUBHLw/seSlyHzlYIt3tZkTTNo="
+  "com/android/tools/build#manifest-merger/31.9.0": {
+   "jar": "sha256-+2oEnk7kJaT1WOzr2U1x4SJZRsuSiIN3tWuFLQRuJjo=",
+   "module": "sha256-lUbTunH75q+XdouOj29X3nkr9mImBCDvren/YcIzV3Q=",
+   "pom": "sha256-XvuRI40f75TPQJ3l5USLiHd2ZojEvsqTGI2Nuk9Hmx8="
   },
   "com/android/tools/build#transform-api/2.0.0-deprecated-use-gradle-api": {
    "jar": "sha256-TeSj0F4cU0wtueRYi/NAgrsr0jLYq7lyfEMCkM4iV0A=",
@@ -902,61 +846,61 @@
    "module": "sha256-NsJVdrGZk982AXBSjMYrckbDd3bWFYFUpnzfj8LVjhM=",
    "pom": "sha256-M7F/OWmJQEpJF0dIVpvI7fTjmmKkKjXOk9ylwOS6CEI="
   },
-  "com/android/tools/ddms#ddmlib/31.8.1": {
-   "jar": "sha256-qxKI5uwQejd8uqPQxVgWD/+lgT9fJjwk3jJwpetzqpg=",
-   "pom": "sha256-MI4y5se+dcVNAcAhGcouGwpTEgFhHRUwctrMyh9p8Vs="
+  "com/android/tools/ddms#ddmlib/31.9.0": {
+   "jar": "sha256-nNyiBuCPvB8B2qGg1k6tKmK4zMWUFWn1GB4n5Kb1+6A=",
+   "pom": "sha256-t7FNNGzDQiGhWW4xS7kFK4eaQGhX8/143vunEBavfNc="
   },
-  "com/android/tools/layoutlib#layoutlib-api/31.8.1": {
-   "jar": "sha256-WlNmJ0cFQdG38fQaxvBq31Jp9lbtOqsj+QmqAgikc48=",
-   "pom": "sha256-2as6GaDp7m1FZ3dLHVLf2F7Lb90FvpHHRSnadVTxLRE="
+  "com/android/tools/layoutlib#layoutlib-api/31.9.0": {
+   "jar": "sha256-KSMuYAdiW1aegnmNLY9VnYlB7OYw/iduhCzYGOv5Sxc=",
+   "pom": "sha256-uQd0r1WJlJpHQxmToR/T20TYoEhnDXPckIzrVNqobC8="
   },
-  "com/android/tools/lint#lint-model/31.8.1": {
-   "jar": "sha256-RN9TaHvhiR2GpSTVixunSp0GbMEyRds32XOe0Uhy8U0=",
-   "pom": "sha256-wGFJ4v/9aXxTNeLFuNxayD3KoHgSeFGOs9w5n2eETAs="
+  "com/android/tools/lint#lint-model/31.9.0": {
+   "jar": "sha256-/Vx9Zgnqot9h3uIN/tRkByg44G0vsugvQ0qOC5eGM3Q=",
+   "pom": "sha256-sdj70twcZ5EVri4eTE5UabLCY8EelGzq5A6XSk7h60U="
   },
-  "com/android/tools/lint#lint-typedef-remover/31.8.1": {
-   "jar": "sha256-W09IUhXKTYbvIxn8OYtfIlHmL1RGvF/Q4AZTZI3d4xg=",
-   "pom": "sha256-5W1Q8sBUBXkzYu33Z/4xxuBRqRC3J8peZVGDoCW0WuE="
+  "com/android/tools/lint#lint-typedef-remover/31.9.0": {
+   "jar": "sha256-Sjujur/Xnm/Ge872R/tOz+r1m0gbEI98LrpNHFxt6o4=",
+   "pom": "sha256-Yej+1owlSbiXiUKYUDVQiMszbNufj54AAI5U/sM5FyM="
   },
-  "com/android/tools/utp#android-device-provider-ddmlib-proto/31.8.1": {
-   "jar": "sha256-2p8/Pa4mVEyQZoVJWEdl1YVKh8Ql0s/ld80002AOoJc=",
-   "pom": "sha256-NPInkuExGclVKHGKQ2ZAmToP6Y2kMetzMSWbidm9grU="
+  "com/android/tools/utp#android-device-provider-ddmlib-proto/31.9.0": {
+   "jar": "sha256-BHrs3WbhBhN/d6UsRC8bg9t9boSWiZgAJR8gbH853mU=",
+   "pom": "sha256-dCPBD8AX+t3vWZF5G2WLpQRdztjUYXjzCTUmfwnf+p8="
   },
-  "com/android/tools/utp#android-device-provider-gradle-proto/31.8.1": {
-   "jar": "sha256-rSNCux1vlVY0AKMiST6hwinLk985RPEmG3OZ9xhJQEk=",
-   "pom": "sha256-2I0Q31txKAdZCZOzeSCIVAf6I+6Px5XjsRh0Kehwflk="
+  "com/android/tools/utp#android-device-provider-gradle-proto/31.9.0": {
+   "jar": "sha256-ZagpFgS/3h9vdcqFMqOBQ57IH9lY8yeCqwBH+2HZp6E=",
+   "pom": "sha256-K7oZD4okHdiadzNCc1ats+cLYJRxVU75vKrJhGfuLpk="
   },
-  "com/android/tools/utp#android-device-provider-profile-proto/31.8.1": {
-   "jar": "sha256-ENEAztXQg3FMHGi7uxC7N16FRvkqsOQhnA5KX/KYEV4=",
-   "pom": "sha256-1so9AMELPuHXLcaLfHaH22+qtFaZMGpX8LZDDhFFS/E="
+  "com/android/tools/utp#android-device-provider-profile-proto/31.9.0": {
+   "jar": "sha256-PnsJj24+yuMbb3kJw0O07AmqGNion0G/kgd7pLBW9FM=",
+   "pom": "sha256-jRCZbxuiPGoThDHepjuKY5Gv5S7nRMnDd4XIpF1hGSs="
   },
-  "com/android/tools/utp#android-test-plugin-host-additional-test-output-proto/31.8.1": {
-   "jar": "sha256-OEUGlN5jKMLEy6aW+cBOzdXOaVI1X2jDoi+VQdHWVG8=",
-   "pom": "sha256-CUtON8+YiI4hUJeUuf4TeLLV5ky8vTqqC6KH6rBjxaQ="
+  "com/android/tools/utp#android-test-plugin-host-additional-test-output-proto/31.9.0": {
+   "jar": "sha256-a6fmrCII10wbtfHRRkq6/GpF2HELIEVaLcAq34cmvIM=",
+   "pom": "sha256-9IsHhq/MtC1S+F4HskTm1TGbveduPuo+P9xx+ZEAOi8="
   },
-  "com/android/tools/utp#android-test-plugin-host-apk-installer-proto/31.8.1": {
-   "jar": "sha256-VD62yNcrLtdFH46TnV2AiQVm8UvCa335yDR1BrJY164=",
-   "pom": "sha256-6fnwQTAB25v6rAJSJGp5w14h2LxdtaxLumPwxnFZenQ="
+  "com/android/tools/utp#android-test-plugin-host-apk-installer-proto/31.9.0": {
+   "jar": "sha256-RXBdYbIQBuhTPmz4q3lYp95t7KzmjtbAnbit4SFthZw=",
+   "pom": "sha256-foNjqS4OQQJ6z86Dru8ATEo06pzPCSQ+0XutRmGLC1U="
   },
-  "com/android/tools/utp#android-test-plugin-host-coverage-proto/31.8.1": {
-   "jar": "sha256-77TXAUqqc1UkagfC5DeiIx+yUlQP8bzmhyyI3I2onRI=",
-   "pom": "sha256-Gx7bBfauiggCCL+TDvaCkOqWB1GLKEfc7J9ebb7dEJE="
+  "com/android/tools/utp#android-test-plugin-host-coverage-proto/31.9.0": {
+   "jar": "sha256-+oZxmj3F3kZffgwCMYRBTCf4/VOjT9VXKJwL9t80AkQ=",
+   "pom": "sha256-0U0dQLS7L3MhSlX9uJfCrCLHiWMOpYlpyt+BhFAn3ns="
   },
-  "com/android/tools/utp#android-test-plugin-host-emulator-control-proto/31.8.1": {
-   "jar": "sha256-rt7F7EYn2JjMzfQtgDjbIOukSVdTxT0bCzeHNEkcr18=",
-   "pom": "sha256-MeOorXh/ZKxexRpn4IWpU49kTp6gh1Lg1alJEpbQ6tU="
+  "com/android/tools/utp#android-test-plugin-host-emulator-control-proto/31.9.0": {
+   "jar": "sha256-pPNKrg+f+gJtv3FRQ23XrlO+y3JiK0DyxHnKyJQ9kxk=",
+   "pom": "sha256-MWH9telT6OK3CGuhK9MXGUixkbn3XYSca4TeU9X+qss="
   },
-  "com/android/tools/utp#android-test-plugin-host-logcat-proto/31.8.1": {
-   "jar": "sha256-kSkCS9jjg1O8o+sm39jjYo4FjVfW6dhFH/w18BZ1HmM=",
-   "pom": "sha256-DuP0vNLJtQ18Yjk1NVoJ7xEnHq3b0nEqs9Z1Snpiwwc="
+  "com/android/tools/utp#android-test-plugin-host-logcat-proto/31.9.0": {
+   "jar": "sha256-wfbrus2tVZtu/k6qKVYVUrMxVjlfBpzZcD/aCcRi3qY=",
+   "pom": "sha256-oSj6862i+aTP8WLGD8qQwxDYslGVj5TqH5FWdGZ6hCw="
   },
-  "com/android/tools/utp#android-test-plugin-host-retention-proto/31.8.1": {
-   "jar": "sha256-PbjtOO9JtpTK6kZq4i47Ns7clVezWJ0OB8DN2DKUWRw=",
-   "pom": "sha256-XF9I/rA3rFj+oFdcWYc8AsWFpCEXbv2tnKs/qDnNFIc="
+  "com/android/tools/utp#android-test-plugin-host-retention-proto/31.9.0": {
+   "jar": "sha256-CPGvlhFbK9As1LaE4ZT1xcJ2PwHI9Z4BHZrsyz/vGGM=",
+   "pom": "sha256-G3TL+ubv/pE3TWjvkND3LZ/s8p+JyFZakt2t/UP6u3Y="
   },
-  "com/android/tools/utp#android-test-plugin-result-listener-gradle-proto/31.8.1": {
-   "jar": "sha256-y99xvKYOFMMOeyz0uQ8PCj6ME498rdh0sNnArgguAnQ=",
-   "pom": "sha256-LZVsbEkGz/Mwgjv6SREDfuNVd0R0UFttT9gZ+9CNRm8="
+  "com/android/tools/utp#android-test-plugin-result-listener-gradle-proto/31.9.0": {
+   "jar": "sha256-1Cm5MS3/oFAzgdHuGxipmb2QHnRWYSsvtIxqXVosr4g=",
+   "pom": "sha256-kjZzvIjkdwNYQbvFGeX+1se/MyglMvneWilwFIjAmUQ="
   },
   "com/google/android/datatransport#transport-api/3.0.0": {
    "pom": "sha256-FTe+vUTaLrfjvnP8QlnhEW8qaKUwX0/iPGzqmm+E95E="
@@ -982,23 +926,23 @@
   "com/google/android/gms#play-services-location/19.0.0": {
    "pom": "sha256-zOYKDEJQ5b5tM/RlBbpyaQSKaNR4hiyHv3Ycae+E2j4="
   },
-  "com/google/android/gms#play-services-measurement-api/22.2.0": {
-   "pom": "sha256-VZgbzY+AVjiBkRAtUWyF8p8JIV2OcyL382QUK0rz0Gc="
+  "com/google/android/gms#play-services-measurement-api/22.3.0": {
+   "pom": "sha256-mj3EJ8n2DS1vhcfvcpr7ebjUPEUNGJ6/o8h7IvlmKD8="
   },
-  "com/google/android/gms#play-services-measurement-base/22.2.0": {
-   "pom": "sha256-r8WiaHBWy57XoUTwStIuogUkXn2lOF2nFDm9qKxbEIk="
+  "com/google/android/gms#play-services-measurement-base/22.3.0": {
+   "pom": "sha256-sBJtVVj8gWCW2fOyNOnVpKhKCfZn6QpmxsP0taQAfqI="
   },
-  "com/google/android/gms#play-services-measurement-impl/22.2.0": {
-   "pom": "sha256-N3lZ8uf1DaDU6KM0wL3ov7IZQ6Jnh4hylguQD8S8Yx8="
+  "com/google/android/gms#play-services-measurement-impl/22.3.0": {
+   "pom": "sha256-Jx1WiG2Lw665Zu4WAQClV/zNsWNkuLcooK3BHFhe0bA="
   },
-  "com/google/android/gms#play-services-measurement-sdk-api/22.2.0": {
-   "pom": "sha256-emeqcDMl5dHXaLXWko/Jgy2xqbmExPSDNhHKyeAbwms="
+  "com/google/android/gms#play-services-measurement-sdk-api/22.3.0": {
+   "pom": "sha256-N6Gbxl0fnnQvjsnoYhkhcDaqOEOInFhTG3mlXShyVCU="
   },
-  "com/google/android/gms#play-services-measurement-sdk/22.2.0": {
-   "pom": "sha256-+UTKeF6cCONrcjX9le2rbXIKaXj0LqUbWwwNClA5jHU="
+  "com/google/android/gms#play-services-measurement-sdk/22.3.0": {
+   "pom": "sha256-WGk1+JxV4eRHfcDu/9kfiKUQqLwubcMzpW7aL/EOdTI="
   },
-  "com/google/android/gms#play-services-measurement/22.2.0": {
-   "pom": "sha256-iJ9ObEadRyN14RckWZbnONmXqr1iHu0qMUHOHqCN574="
+  "com/google/android/gms#play-services-measurement/22.3.0": {
+   "pom": "sha256-liQR+QnB1O6q8fTeimdK6cb614xtAX6KHV6sOp2FLQ8="
   },
   "com/google/android/gms#play-services-mlkit-barcode-scanning/18.3.1": {
    "pom": "sha256-QbW2a8X1FAnADmJ/zDG1WSB2s09Xo2S9iaAcCtlpARE="
@@ -1029,17 +973,17 @@
   "com/google/android/play#review/2.0.2": {
    "pom": "sha256-308kkM3bZR/754TIxbl57GmZa8aHynzWeMfV9lsol+g="
   },
-  "com/google/firebase#firebase-analytics-ktx/22.2.0": {
-   "pom": "sha256-Yf9AiabRHBVS0scI0UhquefptSCd9yilcVOjtS5251w="
+  "com/google/firebase#firebase-analytics-ktx/22.3.0": {
+   "pom": "sha256-M3uAE1jgzLsIq4cnbFuhIha9oWFW+LDuPpqDYLoauWY="
   },
-  "com/google/firebase#firebase-analytics/22.2.0": {
-   "pom": "sha256-KU7/jcXkyy4PEs8bkdCL2eO52puqsEQzLg3WCq18EOw="
+  "com/google/firebase#firebase-analytics/22.3.0": {
+   "pom": "sha256-6b5LjObcC+Y94OuZx+njPPb7GmAcAOfzo17pl/0i9YY="
   },
   "com/google/firebase#firebase-annotations/16.2.0": {
    "pom": "sha256-CFsRHeSXHLO5OP+QAMyAeQEE/WmlE0doTftybmnoUko="
   },
-  "com/google/firebase#firebase-bom/33.9.0": {
-   "pom": "sha256-FLXkcs3kKzXIAVKfc4iWBtEyD3fE6P6qtBROSkbytLs="
+  "com/google/firebase#firebase-bom/33.10.0": {
+   "pom": "sha256-ZJDYylKNOv9LCTryAftfWo2/P1qRwG0qoUPtR7iDrZg="
   },
   "com/google/firebase#firebase-common-ktx/21.0.0": {
    "pom": "sha256-wn7MtIuViBFtb9MvRle8Wd+FUAJDIpNVjbuX6YeK3rg="
@@ -1066,11 +1010,11 @@
    "module": "sha256-ROCgO216mnM9PDsOdJImb3JFw0k+TB2QHi2GrattHIQ=",
    "pom": "sha256-OAu863wJGTNBnGzVU9q9EQjm0PjhE/OoWXQSIOsURvU="
   },
-  "com/google/firebase#firebase-crashlytics-ktx/19.4.0": {
-   "pom": "sha256-FGVrNRi1pBvDQNxcGRYj7iL9NjTzHtUL3oMAclzGiWI="
+  "com/google/firebase#firebase-crashlytics-ktx/19.4.1": {
+   "pom": "sha256-a9IsKXZFnBmBHJ+1nvEchFdirbNTf+l4jKQgcyaAOTY="
   },
-  "com/google/firebase#firebase-crashlytics/19.4.0": {
-   "pom": "sha256-vE3KH+Rvm/eXQphwErkIwAOGBTvJgcBO360U/8R3tGo="
+  "com/google/firebase#firebase-crashlytics/19.4.1": {
+   "pom": "sha256-HgqZ1BZz1zXQ5OQHtcFMkwXROPQ/hLEnCPJIEoy9WEY="
   },
   "com/google/firebase#firebase-encoders-json/17.1.0": {
    "pom": "sha256-yCPL7XoOdb8w/tu6Qv8cDIdS49wW7cz30PLl1stpx6g="
@@ -1096,8 +1040,8 @@
   "com/google/firebase#firebase-measurement-connector/20.0.1": {
    "pom": "sha256-exiY9N12nBHKu6lwJUbWiAEV6B191v8ra+JI7hVtyLw="
   },
-  "com/google/firebase#firebase-sessions/2.0.8": {
-   "pom": "sha256-aGjh9P34PpNV3CdInK3p6cg4uAoCzOnAC93ZXAR7TQY="
+  "com/google/firebase#firebase-sessions/2.0.9": {
+   "pom": "sha256-eIpvBJAdGNk/j9QTILN76QdYDTLlBNu2uGo8fKLgV24="
   },
   "com/google/firebase/crashlytics#com.google.firebase.crashlytics.gradle.plugin/3.0.3": {
    "pom": "sha256-+RoUEI3EikQQ3cppuvFBMnWH6L0MKUs89fxEjnegrX4="
@@ -1122,9 +1066,9 @@
   "com/google/mlkit#vision-interfaces/16.3.0": {
    "pom": "sha256-NCI5LpPH8pwwFJzDfjn1Na0ycF+m4BXYyuio92PnP/Y="
   },
-  "com/google/testing/platform#core-proto/0.0.9-alpha02": {
-   "jar": "sha256-bYqJBndBUPQ6j60IymTiXGBww5vYpvwTslk/KJJC/pU=",
-   "pom": "sha256-J855WUJ6L/7kjQ/rRRKKPzbMQX7YqCKvoigiyPWliyU="
+  "com/google/testing/platform#core-proto/0.0.9-alpha03": {
+   "jar": "sha256-0AHrDMu/yMueqhk6NY5jcSl0Y5d1ZHvpSasjLCsptAc=",
+   "pom": "sha256-O7RSgN8d0clrmgFySmFFZrfWDTNFP81SwsdB+ZmcOk4="
   }
  },
  "https://jitpack.io": {
@@ -1164,8 +1108,8 @@
    "jar": "sha256-05mSkYVd5JXJTHQ3YbirUXbP6r4oGlqw2OjUUyb9cD4=",
    "pom": "sha256-r97W5qaQ+/OtSuZa2jl/CpCl9jCzA9G3QbnJeSb91N4="
   },
-  "com/google/devtools/ksp#com.google.devtools.ksp.gradle.plugin/2.1.10-1.0.30": {
-   "pom": "sha256-PFsB6XyUVLanCVEifpq2Vu0yV+OYeJOnFmpT4jEhNZo="
+  "com/google/devtools/ksp#com.google.devtools.ksp.gradle.plugin/2.1.20-1.0.31": {
+   "pom": "sha256-lrP34a55nJ9OmB1DIOe/SzsXFWRF1s2MvXXH1/1Cv/s="
   },
   "nl/littlerobots/version-catalog-update#nl.littlerobots.version-catalog-update.gradle.plugin/0.8.5": {
    "pom": "sha256-a+z8hpHftExSYVqCqWeS8TQBpXXleMkBkR1/qjMPgoo="
@@ -1190,8 +1134,8 @@
    "jar": "sha256-rOKhDcji1f00kl7KwD5JiLLA+FFlDJS4zvSbob0RFHg=",
    "pom": "sha256-llrrK+3/NpgZvd4b96CzuJuCR91pyIuGN112Fju4w5c="
   },
-  "org/jetbrains/compose#org.jetbrains.compose.gradle.plugin/1.8.0-alpha01": {
-   "pom": "sha256-RjuKuiafQ+cF7RlrWzU/yDaYOho1AOObOhI+RSR2MoM="
+  "org/jetbrains/compose#org.jetbrains.compose.gradle.plugin/1.8.0-beta01": {
+   "pom": "sha256-YIta48TtO9U7eF9kSOG2dRTCBhI9UDvZgNkhWZ/x4mU="
   },
   "org/jetbrains/intellij/deps#trove4j/1.0.20200330": {
    "jar": "sha256-xf1yW/+rUYRr88d9sTg8YKquv+G3/i8A0j/ht98KQ50=",
@@ -1297,26 +1241,26 @@
    "jar": "sha256-oTtziWVUtI5L702KRjDqfpQBSaxMrcysBpFGORRlSeo=",
    "pom": "sha256-724nWZiUO5b1imSWQIUyDxAxdNYJ7GakqUnmASPHmPU="
   },
-  "org/jetbrains/kotlin/android#org.jetbrains.kotlin.android.gradle.plugin/2.1.10": {
-   "pom": "sha256-yw5ArwykJwJ/x3eFK+4+A/0aVxAAd5xeUoRB5hzQrzY="
+  "org/jetbrains/kotlin/android#org.jetbrains.kotlin.android.gradle.plugin/2.1.20": {
+   "pom": "sha256-yWdpfrgyBcRRU8hteaZi8cS2agHN7p9/3Qe7k0ApoTU="
   },
-  "org/jetbrains/kotlin/jvm#org.jetbrains.kotlin.jvm.gradle.plugin/2.1.10": {
-   "pom": "sha256-KoiNElh3d5C3j7zg6xTZUFBwv1uLzKS7YB4s6/pCPtA="
+  "org/jetbrains/kotlin/jvm#org.jetbrains.kotlin.jvm.gradle.plugin/2.1.20": {
+   "pom": "sha256-q8TDh14/l1U6F2qQ9ReI7A9ero4dJkI+qOvb+KpqF4Y="
   },
-  "org/jetbrains/kotlin/kapt#org.jetbrains.kotlin.kapt.gradle.plugin/2.1.10": {
-   "pom": "sha256-HzOk8LbO3qaMYhC518PU/t7EGF2dUIqsqs0933q2Ti8="
+  "org/jetbrains/kotlin/kapt#org.jetbrains.kotlin.kapt.gradle.plugin/2.1.20": {
+   "pom": "sha256-8wVSbaSmA5ebpXA+sbaXrEqO14K+cIhmzWXb9QecteU="
   },
-  "org/jetbrains/kotlin/multiplatform#org.jetbrains.kotlin.multiplatform.gradle.plugin/2.1.10": {
-   "pom": "sha256-xbstrGTXeWR5jlgCBl3v2ypbT+yCJy8gJVDSoDc8Xhg="
+  "org/jetbrains/kotlin/multiplatform#org.jetbrains.kotlin.multiplatform.gradle.plugin/2.1.20": {
+   "pom": "sha256-V9ikuJwOk+iwmY7ijgUHkjDqf3kdEDs8sHOsn9V4HSc="
   },
-  "org/jetbrains/kotlin/plugin/compose#org.jetbrains.kotlin.plugin.compose.gradle.plugin/2.1.10": {
-   "pom": "sha256-8G7X8pmuV0NmJ4GT8tm/5eIc20b2WdZZJJJEaarhD9w="
+  "org/jetbrains/kotlin/plugin/compose#org.jetbrains.kotlin.plugin.compose.gradle.plugin/2.1.20": {
+   "pom": "sha256-k9dSxTFO0fZeMDUx9Bqo8qTBtiIRc9Fe2AN88x9vRII="
   },
-  "org/jetbrains/kotlin/plugin/parcelize#org.jetbrains.kotlin.plugin.parcelize.gradle.plugin/2.1.10": {
-   "pom": "sha256-mFhJxzwtjE7x7+CXbZBP+dtPNPwuK4y4qTxRCRgoVYI="
+  "org/jetbrains/kotlin/plugin/parcelize#org.jetbrains.kotlin.plugin.parcelize.gradle.plugin/2.1.20": {
+   "pom": "sha256-k6JTy3Gr9vrEC717O4tFI1kYfufsZlGEnvKUU9S5WCc="
   },
-  "org/jetbrains/kotlin/plugin/serialization#org.jetbrains.kotlin.plugin.serialization.gradle.plugin/2.1.10": {
-   "pom": "sha256-SSLzw75T148hRtYUcohJ2EMEk8mmzHQKyAlXFjECWOE="
+  "org/jetbrains/kotlin/plugin/serialization#org.jetbrains.kotlin.plugin.serialization.gradle.plugin/2.1.20": {
+   "pom": "sha256-YjXePQABYjdcj3IvCO2hU/CQ4RoDW0qbi+fqxO8UX+Y="
   },
   "org/jetbrains/kotlinx#kotlinx-coroutines-bom/1.6.4": {
    "pom": "sha256-qyYUhV+6ZqqKQlFNvj1aiEMV/+HtY/WTLnEKgAYkXOE="
@@ -1326,13 +1270,13 @@
    "module": "sha256-DZTIpBSD58Jwfr1pPhsTV6hBUpmM6FVQ67xUykMho6c=",
    "pom": "sha256-Cdlg+FkikDwuUuEmsX6fpQILQlxGnsYZRLPAGDVUciQ="
   },
-  "org/jlleitschuh/gradle#ktlint-gradle/12.1.2": {
-   "jar": "sha256-ih3K23CHvkvrFY5M93zE1DAIQ4Ksil2MNwasYgp7Mpw=",
-   "module": "sha256-YHnUzDe0tJ1RnoTYJyN1mAXY2Kj6wdFWYYWuFndzUX4=",
-   "pom": "sha256-XRYcvzzDMQ8Kk1N5bOdEC+1XkCy+zuH5O0DpEeJpCBw="
+  "org/jlleitschuh/gradle#ktlint-gradle/12.2.0": {
+   "jar": "sha256-7Ie8XQiag2FJMFM+hwVx8hYJB9zXbqUE/KlA7Wsji0w=",
+   "module": "sha256-xb5GVdm87pTDHwc3tDc8IYimk09sRtoqEP1Io3GK7Lg=",
+   "pom": "sha256-odmoVmUQz9ox8ex94Mb7ATYKjeYUkUhY2PINBBp2qYU="
   },
-  "org/jlleitschuh/gradle/ktlint#org.jlleitschuh.gradle.ktlint.gradle.plugin/12.1.2": {
-   "pom": "sha256-91IKYM+S8i0Cge4aq9qDPX9obowdiAGEEdtgQd1Dmm4="
+  "org/jlleitschuh/gradle/ktlint#org.jlleitschuh.gradle.ktlint.gradle.plugin/12.2.0": {
+   "pom": "sha256-IzH3uRJILlhKTNZJ36dKV4vsSu3BXy2AuoCM6v2lNl0="
   },
   "org/sonatype/oss#oss-parent/7": {
    "pom": "sha256-tR+IZ8kranIkmVV/w6H96ne9+e9XRyL+kM5DailVlFQ="
@@ -1563,10 +1507,56 @@
   "com/github/bumptech/glide#glide/5.0.0-rc01": {
    "pom": "sha256-t4B6qZ0o2S98YxD/gOEo36btXUzZsH7sQKuU2Bi2kQE="
   },
+  "com/github/hypfvieh#dbus-java-core/5.1.1": {
+   "jar": "sha256-fSBud79i3+AOwgR2bsnMP1d8Q7V5DV8G4y0z+DSQtA4=",
+   "pom": "sha256-Mc5TzmTFMUe9rMPnCbwf4V42DaWHMfGGmX1OuR+qMGQ="
+  },
+  "com/github/hypfvieh#dbus-java-parent/5.1.1": {
+   "pom": "sha256-55zzxdrw2w3FxWI5KEueLCSGtu5TVHIGcvXVKjXrqWw="
+  },
+  "com/github/hypfvieh#dbus-java-transport-jnr-unixsocket/5.1.1": {
+   "jar": "sha256-lNXLV7xl3OWIGstkISoYeEqE//xmzm6FiVDlhbUrTF8=",
+   "pom": "sha256-Kub+oGSz+kWbGvMQzmzbeRaXLxflTyMcUUa8BMWWpqE="
+  },
   "com/github/jai-imageio#jai-imageio-core/1.4.0": {
    "jar": "sha256-itPGjp7/+xCsh/+LxYmt9ksEpynFGUwHnv0GQ2B/1yo=",
    "pom": "sha256-Ac0LjPRGoe4kVuyeg8Q11gRH0G6fVJBMTm/sCPfO8qw="
   },
+  "com/github/jnr#jffi/1.3.13": {
+   "jar": "sha256-eN9fsF1+JUG4Z77cU4sYhAJFpgG7IWD6JoJLtn7ZOHg=",
+   "pom": "sha256-MFPpzkbmtoJmWtES8/actJT5spfxxKg5acEiC3Ulkk8="
+  },
+  "com/github/jnr#jffi/1.3.13/native": {
+   "jar": "sha256-o43QSZUaJ/ekIzif7PAZWlvUFPQY6Q9ayZkmUsIqW44="
+  },
+  "com/github/jnr#jnr-a64asm/1.0.0": {
+   "jar": "sha256-U65ep/pcKE6Ceao0jnud5FSLDK4Qv9BY+iF8eRh15M8=",
+   "pom": "sha256-ndnCmco+ySh9suwmVxpcxhHcIaGk9dLvElWpJPrOR6g="
+  },
+  "com/github/jnr#jnr-constants/0.10.4": {
+   "jar": "sha256-mluM+XmNnQMxuNiWbFI1oixDB2duNYA6JGWebXYJb3g=",
+   "pom": "sha256-4vuXTK0UKwIecApQzXpOkI8C5POzVswKu+k9irSXdLU="
+  },
+  "com/github/jnr#jnr-enxio/0.32.17": {
+   "jar": "sha256-+X+UeePOJw47hSDZ1oMf1F0dy4W7kZVALARUqFLDScU=",
+   "pom": "sha256-XzH7vC6oRQDl8bYcVoYNl5Z/jeNV6wSjLGThnIBcoYs="
+  },
+  "com/github/jnr#jnr-ffi/2.2.16": {
+   "jar": "sha256-/bf66Mi+Zmc04jZkLkHmQ0zxUZ1MgCnQPJpOAZ8X68A=",
+   "pom": "sha256-PVDVuLD5EPuN3sVQNFvODu9C7I3XPFNbT8ycW/hLYLU="
+  },
+  "com/github/jnr#jnr-posix/3.1.19": {
+   "jar": "sha256-LQolZ8PDSm15YNCXDsCya/1We7JCly4PrVFmlXxnFMw=",
+   "pom": "sha256-cGCOJE6I0G8ugQSVTjnOxqmrPkeP7LuEhFz/Z1D8i60="
+  },
+  "com/github/jnr#jnr-unixsocket/0.38.22": {
+   "jar": "sha256-OUur2Io9VeCZpUzZvqe6gl8NVqnKHDU4KR8YsuRbhF8=",
+   "pom": "sha256-KZ3eNuywze11cNbwn35IulD5D4h4doUoO/09Gk0od8w="
+  },
+  "com/github/jnr#jnr-x86asm/1.0.2": {
+   "jar": "sha256-OfNnW5EObpuTgl+ChL7J9K0wRM0gpvfI/54vhpXr8h4=",
+   "pom": "sha256-6oYs472WzLjKNrjp57rvLaP7v73CVrrqqMioc5EQdOc="
+  },
   "com/github/skydoves#landscapist-android/2.4.7": {
    "module": "sha256-H1spO9JcNneOgxvsjYehy6OpKVl1wg7kXU3Hq0WKrM0=",
    "pom": "sha256-X9rVzBkKIIadAnQRm88KhsQFIhLhCDDhDzzg5YoB3Wg="
@@ -1628,13 +1618,19 @@
   "com/google/code/gson#gson-parent/2.10.1": {
    "pom": "sha256-QkjgiCQmxhUYI4XWCGw+8yYudplXGJ4pMGKAuFSCuDM="
   },
+  "com/google/code/gson#gson-parent/2.11.0": {
+   "pom": "sha256-issfO3Km8CaRasBzW62aqwKT1Sftt7NlMn3vE6k2e3o="
+  },
   "com/google/code/gson#gson-parent/2.8.9": {
    "pom": "sha256-sW4CbmNCfBlyrQ/GhwPsN5sVduQRuknDL6mjGrC7z/s="
   },
   "com/google/code/gson#gson/2.10.1": {
-   "jar": "sha256-QkHBSncnw0/uplB+yAExij1KkPBw5FJWgQefuU7kxZM=",
    "pom": "sha256-0rEVY09cCF20ucn/wmWOieIx/b++IkISGhzZXU2Ujdc="
   },
+  "com/google/code/gson#gson/2.11.0": {
+   "jar": "sha256-V5KNblpu3rKr03cKj5W6RNzkXzsjt6ncKzCcWBVSp4s=",
+   "pom": "sha256-wOVHvqmYiI5uJcWIapDnYicryItSdTQ90sBd7Wyi42A="
+  },
   "com/google/code/gson#gson/2.8.9": {
    "jar": "sha256-05mSkYVd5JXJTHQ3YbirUXbP6r4oGlqw2OjUUyb9cD4=",
    "pom": "sha256-r97W5qaQ+/OtSuZa2jl/CpCl9jCzA9G3QbnJeSb91N4="
@@ -1647,40 +1643,43 @@
    "jar": "sha256-8d0j+K40qOkTZnI5kerQ1kmdGj6RY85VDCALAtdqhys=",
    "pom": "sha256-JlupWajhPDoGEz8EtTkWnBAY2v/U0z9TxFOrTLOG9XA="
   },
-  "com/google/devtools/ksp#com.google.devtools.ksp.gradle.plugin/2.1.10-1.0.30": {
-   "pom": "sha256-PFsB6XyUVLanCVEifpq2Vu0yV+OYeJOnFmpT4jEhNZo="
+  "com/google/devtools/ksp#com.google.devtools.ksp.gradle.plugin/2.1.20-1.0.31": {
+   "pom": "sha256-lrP34a55nJ9OmB1DIOe/SzsXFWRF1s2MvXXH1/1Cv/s="
   },
   "com/google/devtools/ksp#symbol-processing-api/1.9.23-1.0.19": {
    "jar": "sha256-vuN5tEleLbL6L56WQysQzr9WCo5udUnVen8oIst6Jfw=",
    "module": "sha256-aT0JqlhIGPS2yK2oI6VLDLK8sITgWgX+WqaA9YlD9G4=",
    "pom": "sha256-Oup3dI9mum/DvGrSjD07+lnt9jMyAYlGCrcIWx88KXM="
   },
-  "com/google/devtools/ksp#symbol-processing-api/2.1.10-1.0.30": {
-   "jar": "sha256-/N22lX2oD+9V3QXK8KjTM9G2P7dAy25LIgl8j7tmoDY=",
-   "module": "sha256-rHxchRb/f9xljGTl4X9QGhc9OcHrCfK4jSF8h1Lr42M=",
-   "pom": "sha256-xeeX3AGTsfKxhMgmzzDqGor//aTXNqoeYk+vujfbSyg="
+  "com/google/devtools/ksp#symbol-processing-api/2.1.20-1.0.31": {
+   "jar": "sha256-dy+FxyWzgCE9grQ9abQImS/U2sr50zJo4kJpQQ6gl5g=",
+   "module": "sha256-4GCAUjhnrw8wK83PqhzRT0jXO0EG852X7TvKh6yL8Lk=",
+   "pom": "sha256-uqoBWau+KpclCzYnONSk6a+seGjjZ5uD4jOeOKVWYHo="
   },
-  "com/google/devtools/ksp#symbol-processing-common-deps/2.1.10-1.0.30": {
-   "jar": "sha256-fQfYoqzAzCjuR4d15Z4KH9ih1bQ/0XHtiPdL9kQkPJk=",
-   "module": "sha256-XayMfp8AsNvCua56A4MdPpQh2g2Ry1OH+8UCyjpGdAw=",
-   "pom": "sha256-coltfly0oQywh4qxP/7qdCFwrA0Awgt1RpNE5ipvlK4="
+  "com/google/devtools/ksp#symbol-processing-common-deps/2.1.20-1.0.31": {
+   "jar": "sha256-qiyLzpH11PQt9VjLY6CXZMYHmKIcyvsue2Iwjdzc2TY=",
+   "module": "sha256-lSn8quFQ0UpsBgHuv2mBUEnzv2asHlnOaO57fU2XnUE=",
+   "pom": "sha256-eeve5b/kHDHPi1u83bvZftu8JhyYbuv+DeZf1WEQ7q4="
   },
-  "com/google/devtools/ksp#symbol-processing-gradle-plugin/2.1.10-1.0.30": {
-   "jar": "sha256-M9dMmfpAiywTZBAS0Dtp5UEzf1hIyTsUfXLOReNtlnk=",
-   "module": "sha256-nFF+Gn4uaMX1X+5rD+NA/oulg8fjJuxWUToZqw7SuUQ=",
-   "pom": "sha256-KVPkgRfbNxNMuaRd8ME9ktV8DOk7XYY663artpf1Fog="
+  "com/google/devtools/ksp#symbol-processing-gradle-plugin/2.1.20-1.0.31": {
+   "jar": "sha256-2ewkT6M+FXQk8eA2jNAWxKI4adwsUftrk6+aUuxIIVI=",
+   "module": "sha256-7q8aYoisLJi7sZRlqpfuLHWSSv1dK+/KO3w7hQP+P/w=",
+   "pom": "sha256-nQnbav/D80/FQo57fXmATVEROP3h0WIeKtEc9mQhXbY="
   },
-  "com/google/devtools/ksp#symbol-processing/2.1.10-1.0.30": {
-   "jar": "sha256-PKI4CTdA3sCbXLXFzbrCkSyPP64R1Y1slBCx+So4d3Y=",
-   "pom": "sha256-oUqC9ER6aP+C5P4JEuEKxozZ09jhdnI7B1Qeo6CgzX4="
+  "com/google/devtools/ksp#symbol-processing/2.1.20-1.0.31": {
+   "jar": "sha256-Ur1VHTVEWTntuCsPTlKCLHVH+Qa8gellmZ5nqSHlQp4=",
+   "pom": "sha256-hMXtNZ96txDxZjUS7NMqc3khjyaZA05mT9lLc/XJV4E="
   },
   "com/google/errorprone#error_prone_annotations/2.11.0": {
    "pom": "sha256-AmHKAfLS6awq4uznXULFYyOzhfspS2vJQ/Yu9Okt3wg="
   },
   "com/google/errorprone#error_prone_annotations/2.18.0": {
-   "jar": "sha256-nmgUy3GBaYik/RsHqZOo8hu3BY1SLBYrHehJ4ZvqVK4=",
    "pom": "sha256-kgE1eX3MpZF7WlwBdkKljTQKTNG80S9W+JKlZjvXvdw="
   },
+  "com/google/errorprone#error_prone_annotations/2.27.0": {
+   "jar": "sha256-JMkjNyxY410LnxagKJKbua7cd1IYZ8J08r0HNd9bofU=",
+   "pom": "sha256-TKWjXWEjXhZUmsNG0eNFUc3w/ifoSqV+A8vrJV6k5do="
+  },
   "com/google/errorprone#error_prone_annotations/2.3.1": {
    "pom": "sha256-PtzmtxG6No7+Frm3qssCFPvWSEFMublllTouftiagZo="
   },
@@ -1690,6 +1689,9 @@
   "com/google/errorprone#error_prone_parent/2.18.0": {
    "pom": "sha256-R/Iumce/RmOR3vFvg3eYXl07pvW7z2WFNkSAVRPhX60="
   },
+  "com/google/errorprone#error_prone_parent/2.27.0": {
+   "pom": "sha256-+oGCnQSVWd9pJ/nJpv1rvQn4tQ5tRzaucsgwC2w9dlQ="
+  },
   "com/google/errorprone#error_prone_parent/2.3.1": {
    "pom": "sha256-dnUl2agRKc0IGWg4KYAzYye+QWKx4iUaGCkR2qczwSM="
   },
@@ -1747,17 +1749,26 @@
   "com/google/protobuf#protobuf-bom/3.22.3": {
    "pom": "sha256-E6Mt+53m/Bw8P3r1Pk1cd/130rR2uuOLdLdYHN7i5lU="
   },
+  "com/google/protobuf#protobuf-bom/3.24.4": {
+   "pom": "sha256-BOz9UsUN8Hp1VR+bCeDvMGMO5CN9CRyg7KceW/t4zOU="
+  },
   "com/google/protobuf#protobuf-java-util/3.22.3": {
    "jar": "sha256-xhX3aHncXDA+TfW5Smr6OVNAWMdUXbLUg/2V2fY8i/4=",
    "pom": "sha256-tEcBsGoGSGXsm1YUqT6eKPrdfU38S0YPIcgZ71Pb4tY="
   },
   "com/google/protobuf#protobuf-java/3.22.3": {
-   "jar": "sha256-WdOI6motLXaujv/3/U0MYMbw9GTD06ub6OWt0JKXVwg=",
    "pom": "sha256-GG6nlBUPW0Kup+xgQd83PR2KioMWJPWKVd67YEPscxI="
   },
+  "com/google/protobuf#protobuf-java/3.24.4": {
+   "jar": "sha256-5WVVIr4apcwfLwkqoDawRFFX8pSSju3xMyrJOMe2loY=",
+   "pom": "sha256-OUEiHKZXgZ3evZX+i3QPRwr3q/MEYLE+ocmrefEPq5E="
+  },
   "com/google/protobuf#protobuf-parent/3.22.3": {
    "pom": "sha256-OZEz1/b1eTTddsSxjoY0j0JFMhCNr0oByPgguGZfCSk="
   },
+  "com/google/protobuf#protobuf-parent/3.24.4": {
+   "pom": "sha256-+37AUFh2/bnseVEKztLR6wTDuM/GkLWJBJdXypgcrbM="
+  },
   "com/google/zxing#core/3.5.3": {
    "jar": "sha256-jYBkwWNv2u9xid2QVcfVmVColAoS8ik5VkRuw8EJ/YI=",
    "pom": "sha256-2KEui/aQVOKt0j15U0FOrv3azskwFAqNFE0frJ5it98="
@@ -1964,9 +1975,6 @@
    "module": "sha256-wJ6AlEsG6VQyD7bf8zW4zdPtMh/QNqwCJGeDo6SdATY=",
    "pom": "sha256-fxYmcf7YzJqfWm8++GqxwL7VqWrz0zD6GKGjbydWxR0="
   },
-  "commons-codec#commons-codec/1.10": {
-   "pom": "sha256-vbjbcBLREqbj6o/bfFELMA2Z7/CBnSfd26nEM5fqTPs="
-  },
   "commons-codec#commons-codec/1.11": {
    "jar": "sha256-5ZnVMY6Xqkj0ITaikn5t+k6Igd/w5sjjEJ3bv/Ude30=",
    "pom": "sha256-wecUDR3qj981KLwePFRErAtUEpcxH0X5gGwhPsPumhA="
@@ -1975,9 +1983,12 @@
    "jar": "sha256-ugBfMEzvkqPe3iSjitWsm4r8zw2PdYOdbBM4Y0z39uQ=",
    "pom": "sha256-dLkW2ksDhMYZ5t1MGN7+iqQ4f3lSBSU8+0u7L0WM3c4="
   },
-  "commons-io#commons-io/2.13.0": {
-   "jar": "sha256-Zx6qOWiNrC/6pGRbPJmAri0OokceSual2hmc0VriNmY=",
-   "pom": "sha256-2z/tZMLhd06/1rGnSQN3MrFJuREd1+a5hfCN2lVHBDk="
+  "commons-io#commons-io/2.16.1": {
+   "pom": "sha256-V3fSkiUceJXASkxXAVaD7Ds1OhJIbJs+cXjpsLPDj/8="
+  },
+  "commons-io#commons-io/2.17.0": {
+   "jar": "sha256-SqTKSPPf0wt4Igt4gdjLk+rECT7JQ2G2vvqUh5mKVQs=",
+   "pom": "sha256-SEqTn/9TELjLXGuQKcLc8VXT+TuLjWKF8/VrsroJ/Ek="
   },
   "commons-logging#commons-logging/1.2": {
    "jar": "sha256-2t3qHqC+D1aXirMAa4rJKDSv7vvZt+TmMW/KV98PpjY=",
@@ -2087,34 +2098,46 @@
    "jar": "sha256-fy8mouSmysbTc8MSdygk2h8uh7j2stXK0gTzr7dDObc=",
    "pom": "sha256-/jizgkm7BJvMTt0/jXnhXxbfm65wkcmZ22VsCXO46QY="
   },
-  "io/grpc#grpc-api/1.57.0": {
-   "jar": "sha256-jSw4Qpn4Tuiqf2cPAOfLJrh+IxzzCRR0MHsyt2kQ9xw=",
-   "pom": "sha256-w/BUp8iGFkfQpVglsKlJ9E/PycZPR5CD2WgTgUxQJhI="
+  "io/grpc#grpc-api/1.57.2": {
+   "jar": "sha256-QrcuZXLAhAVaw84D5u/kM+sF72ILPa9RNqQ1n8csw+E=",
+   "pom": "sha256-x99FUaZPAoKnZugJUU1COEUKdCkFX5x3GIgdFqMQoCY="
   },
-  "io/grpc#grpc-context/1.57.0": {
-   "jar": "sha256-lT/KzYL1MeabduODT1gwutTCKuhBROBY1x3ICnQwJ10=",
-   "pom": "sha256-qyZOgr+2q4lfYBavizzERJWryB52nDD6WprgrRa+bMY="
+  "io/grpc#grpc-context/1.57.2": {
+   "jar": "sha256-m4rIjZzvKBna/+1729LyJoAjfUgsbGcf4C022j8IzwA=",
+   "pom": "sha256-iSf3fWOB4kSHaCcIGWpspyg2i4/XzrsQT9kyS2sSSRc="
   },
   "io/grpc#grpc-core/1.57.0": {
-   "jar": "sha256-O+5IxzvExbVb7Xm+DkhK3ya6Vr675XmN2/NHFO8eHOo=",
    "pom": "sha256-gYQEX1eR4Azyzbz16IRq/Uj1z35aTzj7W4MDx7Lv5Vs="
   },
+  "io/grpc#grpc-core/1.57.2": {
+   "jar": "sha256-WhAHCr/rSWbsTVgJYdzE5/afqDqyUkL5LBdl77B7hgY=",
+   "pom": "sha256-CpcgGv4Xh08DX4ol/7lwZ45Jqt8pksfZfG/5+x1dohE="
+  },
   "io/grpc#grpc-netty/1.57.0": {
-   "jar": "sha256-gdQ/LU7Rj6NBvYQKNzXxQDpwB0oEbhV+J/Z5tyG0ya0=",
    "pom": "sha256-7Z3917HtQ1avs8XRQH3ttjTIYC+0EEebSArYwROe4Xs="
   },
-  "io/grpc#grpc-protobuf-lite/1.57.0": {
-   "jar": "sha256-LFB8AtmBuEohdj1E4Jr08nmIHdPiW+MID2NhJYYH8Zg=",
-   "pom": "sha256-sCO+cAiElIn2Uu7/df0P4aqckF9nHTROFtqv3fkhgZ0="
+  "io/grpc#grpc-netty/1.57.2": {
+   "jar": "sha256-mAnUwQyU0R57KUbN61sohL4goJUQKJVE83Vp8CyHeiE=",
+   "pom": "sha256-ixIWHPKqz785j7Wvw7DXOiGvIGulDD2Pe/T2xLN16/g="
+  },
+  "io/grpc#grpc-protobuf-lite/1.57.2": {
+   "jar": "sha256-/EkX3F1BmsgQ+z8nUjwU514f5QNyFU+rKTJCFe5qlVo=",
+   "pom": "sha256-YHeMHqQHo7oKfw8J3wmegnInjoq8KYIsnPUOGgUvG3U="
   },
   "io/grpc#grpc-protobuf/1.57.0": {
-   "jar": "sha256-SfmG1OqxJhD9ukpokPylLV62U1mJFv24Y6Nm1eKO7Pc=",
    "pom": "sha256-wNy4xn/QHapjJW8Pi2jTcHzrfKhc2qt6PGw/9GDhPdE="
   },
+  "io/grpc#grpc-protobuf/1.57.2": {
+   "jar": "sha256-MWMNip6fCKlZhiAV4wpIY5CL42gMOmhvTB8I0v/q9wY=",
+   "pom": "sha256-xeIpKAIFOXfwRhCxcEhKmh6mrxVBwUSyfRiECsVE+p0="
+  },
   "io/grpc#grpc-stub/1.57.0": {
-   "jar": "sha256-bm7hQVOfoU2fpHn39RFgVUREPH4BHnjic8+UaKoYMGA=",
    "pom": "sha256-bURZSHxiHf8xUQqIgpBjYx6RXS3Md01xkoQYEW5ZqI0="
   },
+  "io/grpc#grpc-stub/1.57.2": {
+   "jar": "sha256-hNKvEnGRaPdjdfKv39brUTOoZe26kkTUDmuWjjrd4dM=",
+   "pom": "sha256-IVnmFKh5R3XrmOLhyFg0q05ZEb4cSnXHFjqZPpyJK6w="
+  },
   "io/ktor#ktor-client-cio-jvm/3.0.3": {
    "jar": "sha256-DTu/x2mCVL2T9SUirJuO2SWX1c+A6j/8DwyfI38zls4=",
    "module": "sha256-FGu1o7iCLmKYoeZ607Es1jHxHMd+gNH8bxcx416yiPo=",
@@ -2443,9 +2466,9 @@
    "module": "sha256-afbKsRnkFQOC0KN4jlYlwR9JSwPdMy5a7GdyrIriaC4=",
    "pom": "sha256-NiGwn5E0JyUU0zDRWqkgYB2yVoWPdV8j0UUFYuNr5rU="
   },
-  "net/harawata#appdirs/1.3.0": {
-   "jar": "sha256-Ec/xhOuqapqAb+DB5yK+/L534Jm77hSRZ9loHCmdE5Y=",
-   "pom": "sha256-cprwhnStsBBPQm3avl4OLq+xzQvVSmEgdtlOdhlTf8A="
+  "net/harawata#appdirs/1.4.0": {
+   "jar": "sha256-5ImfxeiiZ9P4LUl+4BtIEKSxUCPnqBrwqlR5HFe8bBE=",
+   "pom": "sha256-CRqldjaf1HheU2S2BqFS3Mp4x/e3hMuMxwyWwzDk44s="
   },
   "net/java#jvnet-parent/1": {
    "pom": "sha256-KBRAgRJo5l2eJms8yJgpfiFOBPCXQNA4bO60qJI9Y78="
@@ -2468,6 +2491,10 @@
    "jar": "sha256-P1IzWJp5nrZtwpaa+jQz+1aFnT14fFi5vH3Z6G8KJQw=",
    "pom": "sha256-9h/SxEqlg/Kiy8X8Z7DxmpIDyofV8OGNPVAwy+OQgIM="
   },
+  "net/java/dev/jna#jna/5.17.0": {
+   "jar": "sha256-s6lAjnxR4I7w47/MCPRD9uwPYZG6jNfBjVPSsi5b28A=",
+   "pom": "sha256-UBoP8F2EpK0Q9t4lvpT0k5i3CjG+jzoO2fTGtE++/uQ="
+  },
   "net/java/dev/jna#jna/5.6.0": {
    "jar": "sha256-VVfiNaiqL5dm1dxgnWeUjyqIMsLXls6p7x1svgs7fq8=",
    "pom": "sha256-X+gbAlWXjyRhbTexBgi3lJil8wc+HZsgONhzaoMfJgg="
@@ -2496,6 +2523,10 @@
    "jar": "sha256-8mTdn3mh/eEM5ezFMiHv8kvkyTMcgwt9UvLwintjPeI=",
    "pom": "sha256-Mc5gb06VGJNimbsNJ8l4+mHhhf0d58mHT+lZpT40poU="
   },
+  "net/swiftzer/semver#semver/1.1.1": {
+   "jar": "sha256-8ChUbXAya5MxSk9EjP0he1C4AewgMTzUYCipRgT0bWY=",
+   "pom": "sha256-MgwRUMLF3ECTdCP56IjhDZ6LLU4TRsNJhkgWuir+Of8="
+  },
   "net/zetetic#sqlcipher-android/4.6.1": {
    "module": "sha256-6NeZJbYmUlEtku/D9v+0SL97teQQtwDt7KpabA6mfm0=",
    "pom": "sha256-gMRjsS90NbGxi0UXYRjAKoktGFJnfzP7sHF29hI3UlA="
@@ -2511,9 +2542,6 @@
   "org/apache#apache/13": {
    "pom": "sha256-/1E9sDYf1BI3vvR4SWi8FarkeNTsCpSW+BEHLMrzhB0="
   },
-  "org/apache#apache/15": {
-   "pom": "sha256-NsLy+XmsZ7RQwMtIDk6br2tA86aB8iupaSKH0ROa1JQ="
-  },
   "org/apache#apache/18": {
    "pom": "sha256-eDEwcoX9R1u8NrIK4454gvEcMVOx1ZMPhS1E7ajzPBc="
   },
@@ -2523,8 +2551,8 @@
   "org/apache#apache/23": {
    "pom": "sha256-vBBiTgYj82V3+sVjnKKTbTJA7RUvttjVM6tNJwVDSRw="
   },
-  "org/apache#apache/29": {
-   "pom": "sha256-PkkDcXSCC70N9jQgqXclWIY5iVTCoGKR+mH3J6w1s3c="
+  "org/apache#apache/31": {
+   "pom": "sha256-VV0MnqppwEKv+SSSe5OB6PgXQTbTVe6tRFIkRS5ikcw="
   },
   "org/apache#apache/33": {
    "pom": "sha256-14vYUkxfg4ChkKZSVoZimpXf5RLfIRETg6bYwJI6RBU="
@@ -2540,21 +2568,21 @@
   "org/apache/commons#commons-parent/34": {
    "pom": "sha256-Oi5p0G1kHR87KTEm3J4uTqZWO/jDbIfgq2+kKS0Et5w="
   },
-  "org/apache/commons#commons-parent/35": {
-   "pom": "sha256-cJihq4M27NTJ3CHLvKyGn4LGb2S4rE95iNQbT8tE5Jo="
-  },
   "org/apache/commons#commons-parent/42": {
    "pom": "sha256-zTE0lMZwtIPsJWlyrxaYszDlmPgHACNU63ZUefYEsJw="
   },
   "org/apache/commons#commons-parent/52": {
    "pom": "sha256-ddvo806Y5MP/QtquSi+etMvNO18QR9VEYKzpBtu0UC4="
   },
-  "org/apache/commons#commons-parent/58": {
-   "pom": "sha256-LUsS4YiZBjq9fHUni1+pejcp2Ah4zuy2pA2UbpwNVZA="
+  "org/apache/commons#commons-parent/69": {
+   "pom": "sha256-1Q2pw5vcqCPWGNG0oDtz8ZZJf8uGFv0NpyfIYjWSqbs="
   },
   "org/apache/commons#commons-parent/73": {
    "pom": "sha256-TtRFYLB/hEhHnf0eg6Qiuk6D5gs25RsocaxQKm1cG+o="
   },
+  "org/apache/commons#commons-parent/74": {
+   "pom": "sha256-gOthsMh/3YJqBpMTsotnLaPxiFgy2kR7Uebophl+fss="
+  },
   "org/apache/commons#commons-parent/79": {
    "pom": "sha256-Yo3zAUis08SRz8trc8euS1mJ5VJqsTovQo3qXUrRDXo="
   },
@@ -2618,17 +2646,17 @@
    "jar": "sha256-gI+zFm8+Z9rZgRwzECmrFoEkL9Urc1vD8z8oEWf8xy4=",
    "pom": "sha256-utAkGAobRpy9lOXy2xKEG8rFRD2VRWB/Zzz95nfB2HI="
   },
-  "org/bouncycastle#bcpkix-jdk18on/1.77": {
-   "jar": "sha256-Gsf+jv1bLzjNwWW+WgZ1c0/kSAjauScHIB8DpTXW8bg=",
-   "pom": "sha256-j7CSbwLixLLcUuR+uwk/kvHTu28UnCpcyl4qZI0sSY0="
+  "org/bouncycastle#bcpkix-jdk18on/1.79": {
+   "jar": "sha256-NjmiTd+bpLfroGWbRHcOkeuoFkIYiOVx8oWq3v5TLNY=",
+   "pom": "sha256-NeSfQTTeKsMmw6UKJXYsu021bzgC+j9zDMhbZTrQmHs="
   },
   "org/bouncycastle#bcpkix-jdk18on/1.80": {
    "jar": "sha256-T0umqSYX6hncGD8PpdtJLu5Cb93ioKLWyUd3/9GvZBM=",
    "pom": "sha256-pKEiETRntyjhjyb7DP1X8LGg18SlO4Zxis5wv4uG7Uc="
   },
-  "org/bouncycastle#bcprov-jdk18on/1.77": {
-   "jar": "sha256-2ruYwk1yybn1hWM9HfnFzVjZrTc9DNaBNn5qYDpJXVg=",
-   "pom": "sha256-rROCz80DvN2L4TkTwC9E/UadCnalPPLK71vhgK3DayM="
+  "org/bouncycastle#bcprov-jdk18on/1.79": {
+   "jar": "sha256-DYHswxJFNrU5vOmqP+liG3+Eyc7jcbY1pbMceLeasdo=",
+   "pom": "sha256-2PGgaxSddG6dmN5U4veqmy62E/s1ymfYrjls6qxmHuQ="
   },
   "org/bouncycastle#bcprov-jdk18on/1.80": {
    "jar": "sha256-6K0gn4xY0pGjfKl1Dp6frGBZaVbJg+Sd2Cgjgd2LMkk=",
@@ -2638,9 +2666,9 @@
    "jar": "sha256-b4VsoT+L89geOVHARG8XWORCyxUpaObaf6qdFsxBoXo=",
    "pom": "sha256-OS102D++dZke1/n/7tJX1XOU/3hj2vuomdlv0DnynJ8="
   },
-  "org/bouncycastle#bcutil-jdk18on/1.77": {
-   "jar": "sha256-lHZzvLxajd4tL6aIpbdZjQym4qdKfqMM2T8E9rOtaPg=",
-   "pom": "sha256-Fj36ZjL/uSinBcqDciNQys6knM1iPOc2RaXMOw+p5ug="
+  "org/bouncycastle#bcutil-jdk18on/1.79": {
+   "jar": "sha256-xwuIraWJOMvC8AXUAykFQHi8+hFJ5v/APpJC62qyGDY=",
+   "pom": "sha256-4kwftM8WBUBaaYjp5NbksuH0OT/HOompRSrmJe4xHQI="
   },
   "org/bouncycastle#bcutil-jdk18on/1.80": {
    "jar": "sha256-Iuymh/eVVBH0Vq8z5uqOaPxzzYDLizKqX3qLGCfXxng=",
@@ -2744,287 +2772,304 @@
    "jar": "sha256-ew8ZckCCy/y8ZuWr6iubySzwih6hHhkZM+1DgB6zzQU=",
    "pom": "sha256-yUkPZVEyMo3yz7z990P1P8ORbWwdEENxdabKbjpndxw="
   },
-  "org/jetbrains/androidx/graphics#graphics-shapes/1.0.0-alpha01": {
-   "jar": "sha256-fRWT0OiKP6WUshsOKKkifJtCJsl1Ugm2RTUeJNSAhEQ=",
-   "module": "sha256-wLtcSroZOUNjR9QEZE6StQZ+dY0ybR5ZQL112WbAn8M=",
-   "pom": "sha256-QrLk2M0JEkpN1tScCYJAJkKRPAYvkYBeCc2zf+FAf30="
-  },
-  "org/jetbrains/androidx/lifecycle#lifecycle-common/2.8.4": {
-   "jar": "sha256-lzcRGdyeJgTqeMVDMwf/DxRy6IYt19/vXK3ob0IW7co=",
-   "module": "sha256-o7yb3i/+/IFT1Sr8WAQms4rWV2yuE0a7jIPbzFBvAPQ=",
-   "pom": "sha256-BjXG8hQBtELWxoStOF6vEfzeJDv7dZbGk62+tZPwobM="
-  },
-  "org/jetbrains/androidx/lifecycle#lifecycle-runtime-compose-desktop/2.8.4": {
-   "jar": "sha256-weUaJG5p4jfofSib4Ivr2NQG/+n/YKEl6PIHLbYRmWY=",
-   "module": "sha256-x55RdgcihHN1i5WIkdcSS7CaFZRqXEof+5DvPP+xGfU=",
-   "pom": "sha256-R0gxXXQwmLRVFvSZdM4854w2efSmaOw5tTjBGmRa4Bg="
-  },
-  "org/jetbrains/androidx/lifecycle#lifecycle-runtime-compose/2.8.4": {
-   "jar": "sha256-vKChLI38r39zQPaueEeHVboKrLX9Amzaqu0ETR6i0dM=",
-   "module": "sha256-Q7eeNCcX8sx9rQzddNUawtwxbEhmj3jfJsIc8GleED4=",
-   "pom": "sha256-UofDvv5hVYWLH9njHp2UwCQHN3i/fY1Bs4dasp70Gsc="
-  },
-  "org/jetbrains/androidx/lifecycle#lifecycle-runtime/2.8.4": {
-   "jar": "sha256-oFTwYuKeqeEbC/wOcjyMMmHxM61wv9e2SYvLVqakFxE=",
-   "module": "sha256-t/5oq5S4ncDF1wWltk3LDDyDpITimPNfA2x5cRZgHqQ=",
-   "pom": "sha256-DQ7wsV76yiXtdgT6FB0OjT+6iU0wl511DVBpZrZg0Dk="
-  },
-  "org/jetbrains/androidx/lifecycle#lifecycle-viewmodel/2.8.4": {
-   "jar": "sha256-aFRIUvdm0yJNbF4MfGG4Pg1xUGOvM6JtVu5iaIco37w=",
-   "module": "sha256-YdkxJsnivTyFp0+XrYFbxhi5A52bFIOz9OXp6Ayc+Bw=",
-   "pom": "sha256-7VnmgyoqJ4xsYcgDMqFxWJmewWE90Cvir6DZ/PMbvfY="
-  },
-  "org/jetbrains/compose#compose-gradle-plugin/1.8.0-alpha01": {
-   "jar": "sha256-3hahw3AvNbNX3Cu+cGXKLtLA7KVthLIlGTFWY5Ma+CM=",
-   "module": "sha256-BUQoXEv92SIyQifY3nCHqNtVTBss7kuGMFHSTyc/X1U=",
-   "pom": "sha256-80Cdo/6am5WGOS/nBCszn6N9aZd+OhDQ9F5IHm35sQA="
-  },
-  "org/jetbrains/compose#gradle-plugin-internal-jdk-version-probe/1.8.0-alpha01": {
-   "jar": "sha256-GsYKXKw7ps4pQeQ/m2Lph7Z25xxJYBsyQxP7v1V0bT4=",
-   "module": "sha256-3bC1adr3ZL7VzFxq4xErP4ysf8KizpNpojJYa8+gxuo=",
-   "pom": "sha256-Wt9gqZqvgQl2x1x85YI/2sUlNwIdUVv4B7dX7TwE2o8="
-  },
-  "org/jetbrains/compose#org.jetbrains.compose.gradle.plugin/1.8.0-alpha01": {
-   "pom": "sha256-T6vHnFbI93nTAmzpt2CeuhXrAS9zUAew/Hohnt7RBsw="
-  },
-  "org/jetbrains/compose/animation#animation-core-desktop/1.8.0-alpha01": {
-   "jar": "sha256-HRcDzxMBvuHGGGBIDDExeYGDbksLSrCc4pJvxwsKMJM=",
-   "module": "sha256-cbbD4+3177P8I0jv07DJFNGNM3KgbYBrJmCvjgATTYg=",
-   "pom": "sha256-LR0wJSF/ook1mvvqbOY6RhtwjxTKuwmKSvFkcAGtoOY="
-  },
-  "org/jetbrains/compose/animation#animation-core/1.8.0-alpha01": {
-   "jar": "sha256-C07Oz2jPTPm62hThYyyXYEle327T7vkA77h/tZo3xLg=",
-   "module": "sha256-X4BKRHVCbxWHGkwDqV7ky9F+ozyh6CS/FkueG/n8gms=",
-   "pom": "sha256-rpofxIo2hdpyDvuEocJOQSpH+CzkvCX0mo0qdAHtxcY="
-  },
-  "org/jetbrains/compose/animation#animation-desktop/1.8.0-alpha01": {
-   "jar": "sha256-5n03y27s2gu4ytzr0oNs7/EC+h2rd/qqIN+4OXybwpw=",
-   "module": "sha256-jKRzJMVfFVFPTmg6LPhEeeAAmJhqtfdbAfD5r2Df55M=",
-   "pom": "sha256-FJHyV8j5+NE/26KdJH6txSaVi5G9jO1Phf8yEGwrZ0A="
-  },
-  "org/jetbrains/compose/animation#animation/1.8.0-alpha01": {
-   "jar": "sha256-wser/zEzpDGwN77Kxb1lebwiBx6cYrc4DwpL4Ij79pA=",
-   "module": "sha256-hQOFL72aNtAp5wXCtz/LbZycwGN/L845MrN9EbxoNEw=",
-   "pom": "sha256-Qr1uYGWhcmeErGGqOGtgOt+je1QyDuV8666Jh27R8BQ="
-  },
-  "org/jetbrains/compose/annotation-internal#annotation/1.7.1": {
-   "jar": "sha256-sqg9fABDcJ5TdcAeILKOvuRG87gq7EiLa6zvMFOW02E=",
-   "module": "sha256-OBY3qiWg10JF0HpLhxPDjcUBtU+yWvnWHdwzMR9AFhk=",
-   "pom": "sha256-exANVYBe1I3wrGACFGbx1YcGM0wXJ9DQhRrNt302Ptk="
-  },
-  "org/jetbrains/compose/collection-internal#collection/1.8.0-alpha01": {
-   "jar": "sha256-AijPYryQL2PIdvGC1yHiYtO5o+LLjqxrOAH+gE58utA=",
-   "module": "sha256-33WqEipkrzpeaS8JkYQpNxIfqgVdpfY29HsD6lQm4u0=",
-   "pom": "sha256-gB9eS+bOgVNMC3ffx45BneibvXrzkvvYqqx5TWre5Xs="
-  },
-  "org/jetbrains/compose/components#components-resources-android/1.8.0-alpha01": {
-   "module": "sha256-WM+U02X4J47ej3nTn+Dfz8fKe4ezZ+UfbTrX1mlKY6s=",
-   "pom": "sha256-7tG8TQMOWax1bhyWcCnurqkPfRih+KZtDxaxdl+aD50="
-  },
-  "org/jetbrains/compose/components#components-resources-desktop/1.8.0-alpha01": {
-   "jar": "sha256-8D1c3UKRBzLlAbthSdlZrU4uD74EClNcMTVXEQz2jQg=",
-   "module": "sha256-2zn8Awf/ppo2aslZO0sonh5QXc3XRSu8+Xw2vx2/CKw=",
-   "pom": "sha256-CeI3D8/2xu/XSXWIsoURZ6dS+KTEQfcSVJ8MIZyiff0="
-  },
-  "org/jetbrains/compose/components#components-resources/1.8.0-alpha01": {
-   "jar": "sha256-hatvIkWoqwvXwellWVB5KDNFEWNwiGqs9YZIJq5gfJ8=",
-   "module": "sha256-Y4JAs9hB2cOfNtCDrXIR/q636wxUzXXcSycW5+rW9D0=",
-   "pom": "sha256-h7c0rCOq7UlOxDI3k6VklfIsy9agZ+Yxu46sYx8eHPA="
-  },
-  "org/jetbrains/compose/desktop#desktop-jvm-linux-x64/1.8.0-alpha01": {
-   "pom": "sha256-YbFTCdSbp0XokizBqBweVQPDeDRYw6P6mFLgvgcYdgA="
-  },
-  "org/jetbrains/compose/desktop#desktop-jvm/1.8.0-alpha01": {
-   "jar": "sha256-2Fs6ip67CdNdBJYtUb4EBssU13pStEA/Eubz5Wg9shI=",
-   "module": "sha256-s8dcR+03nO0sGJCRwHxlq18fD157xN3IV7mQSWqrGsc=",
-   "pom": "sha256-d/QmsxwPERS5JXmzJCP/WkURNF9R9xV+LT+Nts7kUEM="
-  },
-  "org/jetbrains/compose/desktop#desktop/1.8.0-alpha01": {
-   "module": "sha256-ncEruuOgFLhB5LW2Hcq6cENAtEaicQ/HCuyAiSuF/ac=",
-   "pom": "sha256-C1XcAgBtUvRRswWdBb6m2V3vPryDgQExNLHrVJZVfMs="
-  },
-  "org/jetbrains/compose/foundation#foundation-desktop/1.8.0-alpha01": {
-   "jar": "sha256-/wlX+rLNjFXVkZZhs69+z4Sb4fJgFijERsDkqVWsh1U=",
-   "module": "sha256-6DZSFC9b3Ij4zipLeN2OmWs5aEYCHHVc5zzFhJPYJZc=",
-   "pom": "sha256-qN8TgWcF7+H/fMYu9vgd57EMDbNBS9WxdfGuTYLQmT4="
-  },
-  "org/jetbrains/compose/foundation#foundation-layout-desktop/1.8.0-alpha01": {
-   "jar": "sha256-1Nz1f5PBPjGsu2KJgxP/IOKjJEmVzr2Bw/xAk69qc4c=",
-   "module": "sha256-sKiRVnAjtcTgc0Zxv2/DWMnF/yL7N8CH746kCwC4KYw=",
-   "pom": "sha256-Fog2NyybBQ9bQBMq/36GyHLwLAK63pwy5zX1h/mlRUY="
-  },
-  "org/jetbrains/compose/foundation#foundation-layout/1.8.0-alpha01": {
-   "jar": "sha256-W+zz8YGBVeTqlhzq22QSdcxx26dyDgoksiW5B0yEoC0=",
-   "module": "sha256-CxcHuk0RFWaTSkLCQYNf6ODLN+ROCw4qdAl6w5wl08o=",
-   "pom": "sha256-r5GeQd19aStEwebOnWBegh9wBWg8Qjp4w0Ofi6Mk6gs="
-  },
-  "org/jetbrains/compose/foundation#foundation/1.8.0-alpha01": {
-   "jar": "sha256-veWOTZi8v1f1XaI99JDp48LTdPbK0qRbE4ELcOWO2Lk=",
-   "module": "sha256-n0f6uAlaKSwUuqAWj6I+FjK1pPiqO8AWtjSAHiZz2EY=",
-   "pom": "sha256-aEjK1m2W94JxvZVckeg1ld06MDTh4xZUEeDv3JGHfs0="
-  },
-  "org/jetbrains/compose/material#material-desktop/1.8.0-alpha01": {
-   "jar": "sha256-x3wvgi467WvgbhyIxrvhqEJtLvzcTOk9wci0Ag8+PW8=",
-   "module": "sha256-Orjkqu3rZ2e38MC3UMb8+/mh2xdRiggkpX+VjNMqctw=",
-   "pom": "sha256-nmw0dNN0wkZeV5NO+oSf5a+NK09LMKGZE2HhbtPOW7k="
-  },
-  "org/jetbrains/compose/material#material-icons-core-desktop/1.7.0-rc01": {
+  "org/jetbrains/androidx/lifecycle#lifecycle-common/2.9.0-alpha05": {
+   "jar": "sha256-gpDwCwoP82RmuvqQA016qHp1aMuprcruWNyORfXfsKY=",
+   "module": "sha256-7s50s20jYZa6NuKyBF0DnfnoEHcBnS8x7vQ5g5sqZwE=",
+   "pom": "sha256-p0ByDOtQp8MUfQeRkCpxTsYf9VSagCGPfcU4gs9VmbY="
+  },
+  "org/jetbrains/androidx/lifecycle#lifecycle-runtime-compose-desktop/2.9.0-alpha05": {
+   "jar": "sha256-0oShPRDCm4/pPqXDlBPLjXQGUyug8Tdg98XOOq6Xe4Q=",
+   "module": "sha256-UYoxBZThEBbeM0odsOktOgTuwOJKG1GNosgEsJ5Lnfg=",
+   "pom": "sha256-dTHwKXObmpbwr0H373uRiYYXwbGICPPCNGB+c8/6KWs="
+  },
+  "org/jetbrains/androidx/lifecycle#lifecycle-runtime-compose/2.9.0-alpha05": {
+   "jar": "sha256-P49Ll6XNzcWfegs2GKYoVv1ri5XjdnhZjJYHdsVsuH4=",
+   "module": "sha256-h/p4Y6uj3/5H/IvoDz7o9uMHcg5dMVKoXgezGzMqyQk=",
+   "pom": "sha256-FXPo81iuhej/7YDlbRzNq1Uw97prJF2mWMXaRQ84XU8="
+  },
+  "org/jetbrains/androidx/lifecycle#lifecycle-runtime/2.9.0-alpha05": {
+   "jar": "sha256-CwfeZS5gYR43e4hu+YeaB9NVXxrGoLBodsnmiLRhUxY=",
+   "module": "sha256-4zUXx3dYp80RjUbOxY4q/2Y1qPJJC9arw5XLW9W2n6c=",
+   "pom": "sha256-IOSSxeO3vMMx9FTbH2SFKvbOk2y3zGnUy9zY9MB2pHo="
+  },
+  "org/jetbrains/androidx/lifecycle#lifecycle-viewmodel/2.9.0-alpha05": {
+   "jar": "sha256-lHwsk5FabPEEW8mIeyMwdwb7ub5e+heuyyJIvMFlhdM=",
+   "module": "sha256-lgzTem6wzmR0pJ633B09OMpm4ihwHuK/LVy8tnptKGw=",
+   "pom": "sha256-hIjO0hEKi+cWBBgJHzxoaidCBRUBQfLVV8aoJxOPiMI="
+  },
+  "org/jetbrains/androidx/performance#performance-annotation/1.0.0-alpha03": {
+   "jar": "sha256-mjpaZgFAyeImBZuuK6NkU7OCAMFmzBm5JjrQrdxjOYw=",
+   "module": "sha256-yQcYPwiv7ntNQnHl8wJvzRfCT0O6P+OSUO/mb95kbM4=",
+   "pom": "sha256-vrbIo4MEQn/C6n/3s43ovc6Ua++MHY3ld94y1dDUhyo="
+  },
+  "org/jetbrains/compose#compose-gradle-plugin/1.8.0-beta01": {
+   "jar": "sha256-CRPMlp+Zq03B3Va3dRxzj5Pt5hB69w5mDmRpKRuiAuA=",
+   "module": "sha256-maLaUEEhjuN4ivfRFJfoo43LArBSndFVAysKWTTW3rM=",
+   "pom": "sha256-REKkQchjU5DFBoacOTko7qKHfGjAGha9+ah/coZERjA="
+  },
+  "org/jetbrains/compose#gradle-plugin-internal-jdk-version-probe/1.8.0-beta01": {
+   "jar": "sha256-/Pn15ytCGLv88uJRSS3W217N9RqvX/MGcrQt4qU2cFQ=",
+   "module": "sha256-0ppE8a4qDgqfxhujCifZ5TUC4FUoDUe8Y5dIxlRB1rk=",
+   "pom": "sha256-ureADPmcdwdULKwVLl2kanUgqOdDdfAYS08LBU1hpDY="
+  },
+  "org/jetbrains/compose#org.jetbrains.compose.gradle.plugin/1.8.0-beta01": {
+   "pom": "sha256-uKgtrRQzwtZE0Z8x1TzCkvh4+YN9ilrhUsz4sdZ7rTE="
+  },
+  "org/jetbrains/compose/animation#animation-core-desktop/1.8.0-beta01": {
+   "jar": "sha256-KRrqHKb+qzsKwxzBZG7i5jQVLigruiY2/dfht+DFtQw=",
+   "module": "sha256-iFHMM84HSSRSAgOCrsKdYfHIu5DMmZTz9q1HHy3NN8A=",
+   "pom": "sha256-ktEj0LMeiqYYAVAhthke91juDBRj+POjhmaunbPng80="
+  },
+  "org/jetbrains/compose/animation#animation-core/1.8.0-beta01": {
+   "jar": "sha256-2itqmnRguCNfJRn1SV3FRTVW615wIEJ5mqtOsKdB5io=",
+   "module": "sha256-f1HcNBGbOxs/W3y3KLzSnS+6MWuPdmr8gD4hPAJNFDY=",
+   "pom": "sha256-7uZfj0qlbUk/NxS2peq+ddu3VQ+EyFAdf8bKLoOw3rU="
+  },
+  "org/jetbrains/compose/animation#animation-desktop/1.8.0-beta01": {
+   "jar": "sha256-cunpgaebbblw+8dwFjiSt3PinbG33L8Khlxew07T+aw=",
+   "module": "sha256-y6CAUzXQBNFs3Wc+K4ptU7z/zowRP6B60mb6mD002wM=",
+   "pom": "sha256-pgPX/sqO9On6pGVlio2HrvxWk7HPHiqmxrJEY+s8aYA="
+  },
+  "org/jetbrains/compose/animation#animation/1.8.0-beta01": {
+   "jar": "sha256-XLzzvSvOfjre6ajlp6Yj93xMtrWkZDSjpD0L0eYuLyQ=",
+   "module": "sha256-SaLPYQW/1IP+BuUiOkh8yyILrQhE+ZmP8HWh9khmaRA=",
+   "pom": "sha256-h6PzCsFbbNVvE8+N430LnW90vIsA1u8WBwVPZVN73Z0="
+  },
+  "org/jetbrains/compose/annotation-internal#annotation/1.8.0-beta01": {
+   "jar": "sha256-O/c9yzN/ZThtWtmh2v11rBqftVnrhEkovAJKEUjnK/Q=",
+   "module": "sha256-c5o2giv8MAAMIM4flRRAaStLJsrumYcV9hw4dXeQaBg=",
+   "pom": "sha256-OUJf2wKQYa1RoDUWXNP2kGf1FFduhaSwrYI2RoVsvEE="
+  },
+  "org/jetbrains/compose/collection-internal#collection/1.8.0-beta01": {
+   "jar": "sha256-yqYKS7qgvB4sCNAGAonIUUGTUz1zzGQx4a/HdwnVcuk=",
+   "module": "sha256-xJJDDRWFYUPiDAzE5aGHbrgiqwgBPQ/u5Ocy+hCK0Rc=",
+   "pom": "sha256-twEDDS+09tvFrlIJNd0Mk5e1O9OwPc0q0hOMNB6Ht+8="
+  },
+  "org/jetbrains/compose/components#components-resources-android/1.8.0-beta01": {
+   "module": "sha256-91wWgiI65byTidHJi40EKN4T0FW5nzBKm20i++bepZg=",
+   "pom": "sha256-Cf7nOQbUJ5EXGgFcpWS+WZ1npO6jGB/jolrGJ/lSqf8="
+  },
+  "org/jetbrains/compose/components#components-resources-desktop/1.8.0-beta01": {
+   "jar": "sha256-G1jfMsZ/+08PPbwV/am5WeLsP0PgvFbdsIi+NRI3uaA=",
+   "module": "sha256-/7lfxQpBor80vVMtOfhYMH2amkjzz6oqBf7kG13zMqk=",
+   "pom": "sha256-2eIznqM34dbL2JAPhMDmRt9uTU7omlRocnVRYNm/iJM="
+  },
+  "org/jetbrains/compose/components#components-resources/1.8.0-beta01": {
+   "jar": "sha256-e8FMPqYgKJkHs7xmaZkAXO2nXE2kB7yFltCWXPBpkP4=",
+   "module": "sha256-VXaHERhKjwBBw5GviCHuB+lwJImLO1i5vv1cfio5I/s=",
+   "pom": "sha256-ph43RsPxYgeE4ySv9zJA8WL4Urp9H1BY9xdJuYV+63w="
+  },
+  "org/jetbrains/compose/desktop#desktop-jvm-linux-x64/1.8.0-beta01": {
+   "pom": "sha256-m/fzMSNL8/dhP+37tHPrc+XcaNA9GmADYXo01TjCI78="
+  },
+  "org/jetbrains/compose/desktop#desktop-jvm/1.8.0-beta01": {
+   "jar": "sha256-IZE7EA1GFlcHsrZW7Vs4vI7aD2Bj9VMnh+nRv3+UPv4=",
+   "module": "sha256-Onc/7LuQQnM7F/UwRVxCpG3Kac4LnCglUJgic7qxurY=",
+   "pom": "sha256-4EFTQAFsKgzDqMrkLrapNyE5q6MFLfnGRpTItIY5xaM="
+  },
+  "org/jetbrains/compose/desktop#desktop/1.8.0-beta01": {
+   "module": "sha256-eN93NURZQ3IRdVI0izBR47H1xGHXCkQS3Jw6AtTkkd0=",
+   "pom": "sha256-jFjyn9vpWsW494d8Zc7N51eggYizECxo45UQKDrtVIU="
+  },
+  "org/jetbrains/compose/foundation#foundation-desktop/1.8.0-beta01": {
+   "jar": "sha256-ZGGgpseh2J2YO19dRucWkJnDIeatA80xUBO2VbVPLwk=",
+   "module": "sha256-i6GUALjpKl1kMBbkuOAmWMu1vW8GyMyGPsj48I6XgSE=",
+   "pom": "sha256-YfWApcb5571s6pC3JOl7m4tqQgzODPfd4qGQ/iH5eDA="
+  },
+  "org/jetbrains/compose/foundation#foundation-layout-desktop/1.8.0-beta01": {
+   "jar": "sha256-OCl8mANYZ4ojg1m10ru5DhE2tJuADGsvAnboR1q+SMI=",
+   "module": "sha256-ZFy0whPEt2u2WHHov5CbaHPTyop+U9vLAjDj6XUkWDQ=",
+   "pom": "sha256-EO8oNbiBny9BeNYR88c/HXlH32uQbrqBbldqVM98CMQ="
+  },
+  "org/jetbrains/compose/foundation#foundation-layout/1.8.0-beta01": {
+   "jar": "sha256-DdyKo3B8b9NYKffS9SWUUyCedcAJKZylijaRsHbGiYQ=",
+   "module": "sha256-Nc4t2sd+PfcspjxgP34LOdW1LE5Tj+8ph4tHa89H7FA=",
+   "pom": "sha256-LJVzH0uiRj7/TRTC0MIPaI9VAdisvWjmX6h6kpYdZEA="
+  },
+  "org/jetbrains/compose/foundation#foundation/1.8.0-beta01": {
+   "jar": "sha256-NzPuorE0WQ/LULWrI2p5nyh9mbQAbDN2MBKnT8W/Rag=",
+   "module": "sha256-fDTaJ76eKwROC77Xf6Ij57YQ+x3Jq49x9NAg7rRL1fo=",
+   "pom": "sha256-oAyorbdhBGFDxxGQALnXOclYYVGn3xHzosdnDPRnqVw="
+  },
+  "org/jetbrains/compose/material#material-desktop/1.8.0-beta01": {
+   "jar": "sha256-Jigh7AXNWziN0f9Z2e9q/aE1jUyewBXzjOMf90J7Ngg=",
+   "module": "sha256-EUjx27Q8J8SB7m1M9dq28TUNRreP29sPPF6dWzg4Uyw=",
+   "pom": "sha256-bq8VaF+JbJFoUbazKR3pZj19LEHdFmfWt29NkyooRUI="
+  },
+  "org/jetbrains/compose/material#material-icons-core-desktop/1.7.3": {
    "jar": "sha256-vPbIU7bbL/FI0tOq07en6lTZP8e0Lgr9hA622vGhxoE=",
-   "module": "sha256-yAV+ZSYDvUMajK4Lva6v/pi3mYWezeTrz6rWmD9TKMY=",
-   "pom": "sha256-A6sRbuVGTxfrOp9Ccxb1h0H+QuHOMZQ3/zCpZQIq6d0="
+   "module": "sha256-e0EAWgTkVmrpU/c4diAmlt7sVBJ+ATzce8P7c0ZwNOM=",
+   "pom": "sha256-KPX/59+P3dmEwytjUP1xGPxkcPinV2ocaS8zZq72QKY="
   },
   "org/jetbrains/compose/material#material-icons-core/1.6.11": {
    "module": "sha256-VcHqxOfrTOt14Cav0FTk+LgZBVPgJ2zuvR/HdXisYcE=",
    "pom": "sha256-964wavWzWSCtqddmkygHpwQ7vFLBD8DBVp+BohfGoV0="
   },
-  "org/jetbrains/compose/material#material-icons-core/1.7.0-rc01": {
+  "org/jetbrains/compose/material#material-icons-core/1.7.3": {
    "jar": "sha256-3loMJ34VmMEh0sRgbMA73/69BZ4ys0lN37hMCNUdpwE=",
-   "module": "sha256-oGYnQ0OpNDaCC4vsc0DC7cBMtek21Th/3cmg0cxMv+I=",
-   "pom": "sha256-u0eiA3nxX+jrStlHCyD03RykYQ23Kq8jaZdoIqA6cpI="
+   "module": "sha256-bzMObQpiopITWjDBxT6lGWrXrrBIZ5r2Hk/JKmYukHY=",
+   "pom": "sha256-wDviSkFlDR3YN/+tAA7Mf8y+y2EAoOj0gDmEcMQqhGo="
   },
-  "org/jetbrains/compose/material#material-icons-extended-desktop/1.7.0-rc01": {
+  "org/jetbrains/compose/material#material-icons-extended-desktop/1.7.3": {
    "jar": "sha256-3FXTg9yoJ541ORflxak9GSqV58pPkm7lXuC0Yn+Z2GA=",
-   "module": "sha256-fJUkFx1HLSEYZqpx1J4CDEJiFQO2qp+O8IDUyoorsHA=",
-   "pom": "sha256-vQWIz5QZmd2pxW99KdhWMRVZfFKcyFdWi/sWaH8XqmE="
+   "module": "sha256-PYIoDQjwjMPjN58f/jiHBUovuDfknStj1JIumjf6ecU=",
+   "pom": "sha256-cD/QmE10zp88WXPXTsyyxD26VBml9VT91Ux0URHkfzY="
   },
-  "org/jetbrains/compose/material#material-icons-extended/1.7.0-rc01": {
+  "org/jetbrains/compose/material#material-icons-extended/1.7.3": {
    "jar": "sha256-nnUXmWRicyD/GxtzAmklR01GX+t6idYpX40vZNxNQ6Y=",
-   "module": "sha256-kyKTZ4AVNk+C9/eMii+GFdkrFRqKdUG/6yCtaggKkhM=",
-   "pom": "sha256-NsT2Q6Ixc0xUuzCwvUj16lUZpq/KyRheLr0hj2160yU="
-  },
-  "org/jetbrains/compose/material#material-ripple-desktop/1.8.0-alpha01": {
-   "jar": "sha256-06pcG1WBF8NaEcF/Ox4FU9zRcyduaWzflD1gH/Y/Qzw=",
-   "module": "sha256-d3rnAjKQxR6udT13M/U6v2z4FzLspsaqssFPla3Sj7M=",
-   "pom": "sha256-WoQUKGsS0Wn4KhEyeKWC0UqZhxXr6/8RgsMLGcRhsIE="
-  },
-  "org/jetbrains/compose/material#material-ripple/1.8.0-alpha01": {
-   "jar": "sha256-k4lak+wU/hmING03mgx3S3qk0usrFPIKfTp2vVDkgbg=",
-   "module": "sha256-UzOtmeBvEPqYeS5XZBNH418t1r3llQoTV7tgIQfzuqY=",
-   "pom": "sha256-sWBY50VOtp2dIa9AbftRrp77bxzBZ35Nw4dcvtIHkvM="
-  },
-  "org/jetbrains/compose/material#material/1.8.0-alpha01": {
-   "jar": "sha256-4FqBfP5ndwJ1FWdcXjQFStZ1U/Wec5pIdkK7dWaPLCs=",
-   "module": "sha256-22xi3a2XSJIiZo3NpnHv6ekz1QOt38YoDepfX0P5TXA=",
-   "pom": "sha256-PsJ6YkF87K8YGMuxW96paVTaib8UBoOrK0Lkhyi/4Gw="
-  },
-  "org/jetbrains/compose/material3#material3-desktop/1.8.0-alpha01": {
-   "jar": "sha256-mLaZzdeJLTDszZKYwlURzHvh3+9+ENNlnyhxqhZBTPU=",
-   "module": "sha256-M+hezgPbJVH7EJdsX0DHJLd4bChRU+ONKSNlVjGb++o=",
-   "pom": "sha256-GZIxUufAE6aU+N/Eaq33fwbzB+Tr9YdbkV2zwc7vwpA="
-  },
-  "org/jetbrains/compose/material3#material3/1.8.0-alpha01": {
-   "jar": "sha256-H4cTxY4BYOVYdq40BNeUdZEy+hPrQMHWjNCFpCNo5Fg=",
-   "module": "sha256-ZJTwlNKtGmiBMfVkcrsQ1WnWkHJHQ/WBj+N+60e4SYg=",
-   "pom": "sha256-b2QcW8FfjP1Ttg+Q6vrdBqv7j7RZeBfAKPM4MtnL45s="
-  },
-  "org/jetbrains/compose/runtime#runtime-desktop/1.8.0-alpha01": {
-   "jar": "sha256-C2k8vSeMDlISdgi1h782KFVz0/I3HNofoZv6djZ2mj8=",
-   "module": "sha256-G3w3L3Ds4y68HSS2Tr7SMEA/8dIlN47ZPk50sqF3RI8=",
-   "pom": "sha256-c5dOTqdnYGRyqmg1YebsmHENjBl3nG82k/PcnOgtAEE="
-  },
-  "org/jetbrains/compose/runtime#runtime-saveable-desktop/1.8.0-alpha01": {
-   "jar": "sha256-n+00fE9o3QY4zJgGD+Bz9wS9GGuJQB4SI/LJ4WNRdr8=",
-   "module": "sha256-pvTReyDDjLqS9bcy490R7xK8GT4WGLZdJATIXcPWttY=",
-   "pom": "sha256-5XOn0lGEM3KBNMQwLTyUdQj3dBQz1x6Dgucbena1Zxw="
-  },
-  "org/jetbrains/compose/runtime#runtime-saveable/1.8.0-alpha01": {
-   "jar": "sha256-tvzXL4v30YmhO75zOgBH85EfOPg+3BlYE0OfKswYUjk=",
-   "module": "sha256-gsgvIGL6tchg0dNanoZ/Z7wvN5at9jett6JjoDd4kDY=",
-   "pom": "sha256-2UzlBSu1hmlltaU5RgcrfSFS15hwV9B2qIADsJfGiWY="
-  },
-  "org/jetbrains/compose/runtime#runtime/1.8.0-alpha01": {
-   "jar": "sha256-8b+jwAYGHUPRQhoFjpTrYKF2FXyXqxP3lKqi6WNlm+k=",
-   "module": "sha256-riqdranUGCBv+2dSuSKd2PREhAfsYg25pdP9oBN3P0Y=",
-   "pom": "sha256-iu/tiom3RlLf7hrgojep2VY5ovC+vZWwp1Kna4exsZ8="
-  },
-  "org/jetbrains/compose/ui#ui-desktop/1.8.0-alpha01": {
-   "jar": "sha256-G3Q8Q/vt7btw1UT0ARAMxsLugye/N1PJ8CMbcRFRlAM=",
-   "module": "sha256-KagkNz33Cwel9/MTW1BR00swBugk4fkDj47k16mzuX8=",
-   "pom": "sha256-R4yiCDVT5a4lqcGJazbfEw4RnyDFu3aYNuQrjAD9bXA="
-  },
-  "org/jetbrains/compose/ui#ui-geometry-desktop/1.8.0-alpha01": {
-   "jar": "sha256-YQuty++iS/gxNGJnw4VXiEZhocUzG8sJD26JDw46n7Y=",
-   "module": "sha256-lm+OcRre9PrPBIU/WyabKv/Ony8s57i7KkLC1s5SiUU=",
-   "pom": "sha256-SXtA4lY4BEpM5z8GlXdqzoRZr+LZovQQgIr09Gi/8oU="
-  },
-  "org/jetbrains/compose/ui#ui-geometry/1.8.0-alpha01": {
-   "jar": "sha256-BDlidGhbkSnnRFGjDjUMQrdSebBdBkKdtipxt09ElJk=",
-   "module": "sha256-/9lQOYYTqudwsdDNOXoqkHZAwEQbxsYcEff3n15bO3Q=",
-   "pom": "sha256-08Pq4fgWrn9SNfkYOw6sTsQbs5YqYhpcxp8GlnUdpV4="
-  },
-  "org/jetbrains/compose/ui#ui-graphics-desktop/1.8.0-alpha01": {
-   "jar": "sha256-4osIRnJ76FRLn4WwwiNHs79PX82rpiOwurGL+2+UMxk=",
-   "module": "sha256-1TykST7JFRuYJgi3yd23pJ3nnjd9wd20wYyx6mncugM=",
-   "pom": "sha256-O6jpD+CgoGDQ0PndQyYk840hjmzeCTGIqHW0DTTViLw="
-  },
-  "org/jetbrains/compose/ui#ui-graphics/1.8.0-alpha01": {
-   "jar": "sha256-SL0873PN64RI/fC4zNxvJtJFTLf/cWpmId5Vr29h2Ww=",
-   "module": "sha256-pOLJV4O+uOsAgrAg+a0q9DypVrUa8gTUug7l2WJyiJ8=",
-   "pom": "sha256-onu7Jq/blbgRnfXQ2qldgy8HsjU/c3Og1NY7O8ZX7GM="
-  },
-  "org/jetbrains/compose/ui#ui-text-desktop/1.8.0-alpha01": {
-   "jar": "sha256-6wCDp6HK+BqTmGjfi4XvflVhNKTWfv4EHa3En0riEZo=",
-   "module": "sha256-06fz7vCoE/Fin5s/puMMBHpkCnXGCgullI39dxbdWRs=",
-   "pom": "sha256-KokK6KzRtjnWHI/hWal+6LR3ogZ4qinHNEq9a9x5Is4="
-  },
-  "org/jetbrains/compose/ui#ui-text/1.8.0-alpha01": {
-   "jar": "sha256-cVv8BHMUrP/R2KdhKQzQB3yjE8Hi6zAd5kZhTJ+k5E0=",
-   "module": "sha256-xkINXI3wPEsodI/QUavJELILt/LQDXpax88dU9GexL8=",
-   "pom": "sha256-tkytdUh1IxPb4cXtN3zbtudx3Ne+pPkEovuN9ezH/GM="
-  },
-  "org/jetbrains/compose/ui#ui-tooling-preview-desktop/1.8.0-alpha01": {
-   "jar": "sha256-xc+tCxJel42RX4tMOGMLxdVI5Z/ooOg4wMyEKDxgWUM=",
-   "module": "sha256-xH7z7C47ubDBFFlyk4CEfYziha/+wkWAayZSwXUzYGk=",
-   "pom": "sha256-nm0hYhBNqMt0ihDS8VkaPA4VtCcFIpy7hv3YvaYoP5w="
-  },
-  "org/jetbrains/compose/ui#ui-tooling-preview/1.8.0-alpha01": {
-   "module": "sha256-9Bhv1W9UPEjioxmeh5J0VyA9OOkdFemt7n/ttTyrSek=",
-   "pom": "sha256-GiwwsZCg8eGXe2RE2AvvhKBtCh1P2QlJnSciKrSIpks="
-  },
-  "org/jetbrains/compose/ui#ui-uikit/1.8.0-alpha01": {
+   "module": "sha256-sfqa12veAdmGn5uwxxKc0rByeU8jfgTRXj73yKZqSHI=",
+   "pom": "sha256-3NyiJy7t6vlAZmO5s4zMl8cXnoWqHKeJMuxhIuVZlYw="
+  },
+  "org/jetbrains/compose/material#material-ripple-desktop/1.8.0-beta01": {
+   "jar": "sha256-vW+Je+w5CQLiVd0+HXLXY5jV6C3r1PDAbDCltfCsSVU=",
+   "module": "sha256-4JsilKWKK99cpe0cCHKM0gsU1IAbIb5MF76JadwOXfg=",
+   "pom": "sha256-ctSA45UZRUlNW6yrjY2yg0qi1WhQiajvUX1xVUo4vaw="
+  },
+  "org/jetbrains/compose/material#material-ripple/1.8.0-beta01": {
+   "jar": "sha256-ciCHg5Zlhrj2fYfSXRO8CJn6SBGehShKyXKoF1krAA0=",
+   "module": "sha256-CuvPUFvoz1MtLLT3CZcZIOOZgKq4oXSpRdqRQ8ur8uc=",
+   "pom": "sha256-tFygTUKyqhNMZAPua6lAbAilJHEIWMaGCI5k9S1EHiU="
+  },
+  "org/jetbrains/compose/material#material/1.8.0-beta01": {
+   "jar": "sha256-4DRVwvo9PgarX7n3MdQaqMr27phTczzPI4IRz9NqSFw=",
+   "module": "sha256-lZHWTHk5tJIscWpQIqPvZJ3hzNzpmwjC9eiO6uDqU7k=",
+   "pom": "sha256-7wHX1aKkRX9nPoHeTNgbfyHfsrQwpLlvzI5rR8ZGMR4="
+  },
+  "org/jetbrains/compose/material3#material3-desktop/1.8.0-beta01": {
+   "jar": "sha256-cSPLm67NEs/jpw7jIC/e3IYM1ABFiwsH7vjl6Xyd5q8=",
+   "module": "sha256-ELgUY4oI4Ao/YrviqcsmL+3jSoY/7aWHrlJRzzVkhS4=",
+   "pom": "sha256-JriT6lDUpNUy5Q4+ZAiBZxyEwOELVEX7HMkMGQHHamc="
+  },
+  "org/jetbrains/compose/material3#material3/1.8.0-beta01": {
+   "jar": "sha256-FqSaBj4w3W1sHMTILybWILZbSeOoED52roD82aVqR/g=",
+   "module": "sha256-Z0YZliGmIFGXrS4gl+Eio+0BgWk4/8NPSbsxpUTeE+4=",
+   "pom": "sha256-DUOZsqEfoNNjUDd5PN/DP8x0wlv3V7iB7WWsC0ADT04="
+  },
+  "org/jetbrains/compose/runtime#runtime-desktop/1.8.0-beta01": {
+   "jar": "sha256-dYqLRtj3TT3WoY7PUNssBl2hcU1Tker6jPwNSuAFYyc=",
+   "module": "sha256-8ZvxhdJlCNj3gV0H6974mcvmMIS+J/5ckEO8GE5NiMI=",
+   "pom": "sha256-I0dCELGVMnTCEYIAk7VSa0iK2xXYc6fU1jT/tCgq+sQ="
+  },
+  "org/jetbrains/compose/runtime#runtime-saveable-desktop/1.8.0-beta01": {
+   "jar": "sha256-M5d4mfkEp+5caZLXkWOvWdIUzYmLCvPTfglOw32O9Zs=",
+   "module": "sha256-e3k5vv3ouWSLXBE9E64p4zJXGzLbLTb+BgnOnD55i1I=",
+   "pom": "sha256-tDAzy3gZsSJEhrv5EpbqcwJ1A/SJWKquXAEtwG7pKj4="
+  },
+  "org/jetbrains/compose/runtime#runtime-saveable/1.8.0-beta01": {
+   "jar": "sha256-XxrKvPaoFETSCk4GvZM86H8Yms1QboetbdZQ8FysBjk=",
+   "module": "sha256-tYNTUBCdN80EAPGqJq+tXSOsLT5iiQCt5rJT8gJSmaw=",
+   "pom": "sha256-QN0aPd8lkTCW9hLmcfWAM+fH+BXlKIdy95Y59lRJG6Q="
+  },
+  "org/jetbrains/compose/runtime#runtime/1.8.0-beta01": {
+   "jar": "sha256-OUHgCKAEFmTuoHEthZjNlXqwRc+PrKwAM7NcWiUePqE=",
+   "module": "sha256-BsMJAtGiJpGgXunmeYXsx3rav8wsmhsMyaGwVFIOnL4=",
+   "pom": "sha256-Lq5aU+sne1f6jSOVc0Xo7pT4iEEVaITTRSBjaYhrsuI="
+  },
+  "org/jetbrains/compose/ui#ui-backhandler-desktop/1.8.0-beta01": {
+   "jar": "sha256-2TtvBgXT16ftfFyheCy/yRlMpKB0zoz75bYBhhgEXvs=",
+   "module": "sha256-bSjlrm7nizNMBY1fkQPLo9siDpAZdf9JaR5Wnwoktfk=",
+   "pom": "sha256-yGNqmkcg/2i3HReVoYUVOX4Sjh+rt9BJvLxon8xizqo="
+  },
+  "org/jetbrains/compose/ui#ui-backhandler/1.8.0-beta01": {
+   "jar": "sha256-j57zZ8QNMmM3vhrTFMEdaeczJ2fvGCfUJpBopDe40rc=",
+   "module": "sha256-ybRqfJqppmQkiNRAejxlHP8pPfwUpEeCmcoJBTvoTEM=",
+   "pom": "sha256-uxGHcoA2YzJ40v5RWLI866RZ9d02XfMv7TMDeVi6rQA="
+  },
+  "org/jetbrains/compose/ui#ui-desktop/1.8.0-beta01": {
+   "jar": "sha256-Qqg7Y/QhJ7qS7PoLlQucykKNGBvJgI0eWkuqXta4jn4=",
+   "module": "sha256-o9fsgneOv4FKhh0YJKDiAn/JsBAscAiUsDnoHs2mNsA=",
+   "pom": "sha256-OOtFkQz7AJQgPt7ysNL2GgtzfUMMskK77qPDe9aR5z0="
+  },
+  "org/jetbrains/compose/ui#ui-geometry-desktop/1.8.0-beta01": {
+   "jar": "sha256-wi1EyFpdVX9holthBwT3BQfHrU/RYa9xK+Ot9cZhRCk=",
+   "module": "sha256-WZrHYLRyC41WOMfrMWpx0oyGJ+lJSvld2h4wzyyQziQ=",
+   "pom": "sha256-+gJQ0wgAPJdVpKO4FBQR5nfiHvFKEsahXaPOcKk5xUA="
+  },
+  "org/jetbrains/compose/ui#ui-geometry/1.8.0-beta01": {
+   "jar": "sha256-JOQcEGGrvMqta35azfc6XsPHM1eYqi5Et/8ycADRRUQ=",
+   "module": "sha256-8uUyWfLGVNBTDwjISX5897VkbSjao/rdNB7c9jFzSKc=",
+   "pom": "sha256-aOeDVBofuWFiyBbquffvcBGVB/F08OXLRswWlUiDjko="
+  },
+  "org/jetbrains/compose/ui#ui-graphics-desktop/1.8.0-beta01": {
+   "jar": "sha256-dgUyDYIUnaO3j7g+l6AGw2zuQcnm32vs6eZ6njvSeCc=",
+   "module": "sha256-o7gKGc7+skAXRUqMMuFpw73n+B+kWass9ZxS+hFYhC0=",
+   "pom": "sha256-cdnOjur8BKa/8hYRj8sVlDaFMPREgpafyz3PARmPBlU="
+  },
+  "org/jetbrains/compose/ui#ui-graphics/1.8.0-beta01": {
+   "jar": "sha256-M3Hta0PX4smwTXjTT0lNV3rBGd27cBtGR/WiV55gczA=",
+   "module": "sha256-QPD8mN9WQ8l5oCwTW8LatxoAiwo5/v/eKXgD0pvS4nY=",
+   "pom": "sha256-c3A979Yv7ynnzmOvsgvlePL1wfZv6edFe6V0WgYvG6M="
+  },
+  "org/jetbrains/compose/ui#ui-text-desktop/1.8.0-beta01": {
+   "jar": "sha256-647zK5XWCZCYBUzUlLAPHJ492qSeFkwpbdA4ZscbxF0=",
+   "module": "sha256-scBpDKR8KVotkiwzeQeQKSwENsQHxbzbIL41xaASAjE=",
+   "pom": "sha256-FF38fRu5nY5xL2KVawcGNe9Tlow2Hrv4FwP1ziPuuqQ="
+  },
+  "org/jetbrains/compose/ui#ui-text/1.8.0-beta01": {
+   "jar": "sha256-g58uYBrBySPJqEArFzyCAl1maqHmFK9eVCOAjYXiGeA=",
+   "module": "sha256-zmokgLCTd85E72Fd+1tGgyi0hF3mRV7t67KLDyjKixA=",
+   "pom": "sha256-Jriu43q1bh4p4b2RQu3v1SDw/jY2ruk0vhrvkzCPnX0="
+  },
+  "org/jetbrains/compose/ui#ui-tooling-preview-desktop/1.8.0-beta01": {
+   "jar": "sha256-SXgjEEYpWRoL9Au5lUam/EP84Ku7O/ysdGdI1g6NuoA=",
+   "module": "sha256-DBt0xh7kNeNaoKBPDR/9pU2Ret/jhN4txr1ocRvyo6s=",
+   "pom": "sha256-xyzy5bRejzIkzOjDPmjJUGlTOF8YyHDLNrpCpFUd8gw="
+  },
+  "org/jetbrains/compose/ui#ui-tooling-preview/1.8.0-beta01": {
+   "module": "sha256-SnUnSc1I0pY0SfDQ1ah5RaV2MhKvPjdHlMhucsOK9V0=",
+   "pom": "sha256-9+ywqvRvTRclxMJiEjhwenbqwdwvlzg8ceMKv7A8NoM="
+  },
+  "org/jetbrains/compose/ui#ui-uikit/1.8.0-beta01": {
    "jar": "sha256-GhOzmt860nZ/ln92S6Cg0u0qLQnu8xDyLSwDBNe9pss=",
-   "module": "sha256-YQYMivsxKw4IN+KKdbRxNW60q8TKbifAphF2BO47TGc=",
-   "pom": "sha256-UCNYduD3/tneY3ehBqXbm4Shx7NsV012Ct0OfASkaQM="
+   "module": "sha256-qkPfXGmqcUhoHNLu20QssJfv5HSTcm4lacuZoVhD+DU=",
+   "pom": "sha256-vXGgWXL39LzNrX4qtUZRShmLP7Q2GLuhxgFbLU+TucE="
   },
-  "org/jetbrains/compose/ui#ui-unit-desktop/1.8.0-alpha01": {
-   "jar": "sha256-dPxcH0T/c1gSbzA1rwWsTnHhv+lNjxuS5ayOoNqvmQ4=",
-   "module": "sha256-jWSWpUdoAjw8vpPDiCaK6Jm7Piu6y8Q8xWxjPJMTnF4=",
-   "pom": "sha256-MvAPZ6Ov+djVOrVx7bLdqjcMHQAckgXB0sVt0YfCmvE="
+  "org/jetbrains/compose/ui#ui-unit-desktop/1.8.0-beta01": {
+   "jar": "sha256-UFp3/NVE2OFY461bhSre/Nlh64+9NB/rjiGmk5UtuQY=",
+   "module": "sha256-5XWJBpREwoxSRBuSVHS7ltHF7ZtmllzAi6RJ8PQoK8Y=",
+   "pom": "sha256-pGFFNotWXf56aj6BHj1jMnwCsAeJ1q4Uks8Hegi/psM="
   },
-  "org/jetbrains/compose/ui#ui-unit/1.8.0-alpha01": {
-   "jar": "sha256-v5QbwfKXxI5TR+CdFdpc5Ygc0Xuc7Kcy58Hreiaq++U=",
-   "module": "sha256-fhD/n3DNOHb5EEup36UUcC2iyF6DD6J42CZCz9bNbzQ=",
-   "pom": "sha256-kTkP3jEOf9tChLFt+3jhXaQd+0k80+dJtEetcvi7YSM="
+  "org/jetbrains/compose/ui#ui-unit/1.8.0-beta01": {
+   "jar": "sha256-EOXyY58gyImOOKMZq5AI0CTuW5L6/HWqKBmAL8j2tys=",
+   "module": "sha256-8advOmRMaNYf+byFaqSb5AKjpQ7dNH2XFKEEKb+0d3I=",
+   "pom": "sha256-1e2heqVZJPqBCsuAzbcQFaqCOZjyYY+pF60jReIIVD8="
   },
-  "org/jetbrains/compose/ui#ui-util-desktop/1.8.0-alpha01": {
-   "jar": "sha256-4ppiiscNWAWnGNfmIddtHLYffq3shBELgluN5CBHBOo=",
-   "module": "sha256-CuXWJ4gmUUHxjoEZcqjSDqBVg04QtLY3aNRyGKQt82Q=",
-   "pom": "sha256-wwy9bcFG0rGK9jirFbVviC1Zb66aT3z8bN1wg9moqus="
+  "org/jetbrains/compose/ui#ui-util-desktop/1.8.0-beta01": {
+   "jar": "sha256-zdnzOHJxDBTfdVDa2/yR1VrZo7cTRDHCr460L3V+F68=",
+   "module": "sha256-/lne797vdTUTrc6MUMvlJcx5Qe2OgoZdYI57HUoJkdU=",
+   "pom": "sha256-YXznzxqM0MZg7h7o/QY3wwlfTMCATCStbqTf4bQNvYI="
   },
-  "org/jetbrains/compose/ui#ui-util/1.8.0-alpha01": {
-   "jar": "sha256-drVVC1NtpTd8RgvU1JTn1nQQBGCfrT6bUePqesm4mII=",
-   "module": "sha256-dxHfWV3xbmaovg9ktldQ0VTjrrELEQmKAZMh273KXfY=",
-   "pom": "sha256-Aq+FtSLM6fp+pdao5ph4d8vpOjVVvHCM6AThbceToeU="
+  "org/jetbrains/compose/ui#ui-util/1.8.0-beta01": {
+   "jar": "sha256-kyHyMED+cmZMHwDYKUmfVWx/y698I73CZ87c7to0qQM=",
+   "module": "sha256-Jpm8HTfYb0gwWy0ip89rcm2PHOmsOPyDs66L7OT1znU=",
+   "pom": "sha256-btQkBRSJC/pA1nEcQkf4A0H0l+H8l3UxhvYqoCD4Lmk="
   },
   "org/jetbrains/compose/ui#ui/1.7.3": {
    "module": "sha256-J8FPurfduHkXlIICLhDqISQke00Ld75EiX1iR+2ISLs=",
    "pom": "sha256-GU5fG2j9V814sN/SkSawoXEy/jGvL06EnvVQnSjzie0="
   },
-  "org/jetbrains/compose/ui#ui/1.8.0-alpha01": {
-   "jar": "sha256-fRdNrpn/4LTBKq4ecSTCRv6MwZ1RjDXmA1/C/huTO5A=",
-   "module": "sha256-1OMx/0jyIlUnnWgcbLaJKJatHG90pDMuva0L2VcbyEo=",
-   "pom": "sha256-U1z4qmGGAGEu0vuxm971AogjEdLAVHMxKKoBVUh+Dgg="
+  "org/jetbrains/compose/ui#ui/1.8.0-beta01": {
+   "jar": "sha256-GKk3rHdpVNdFuUrJy0Jp2K76d+6SS0fipEAdhaokyqE=",
+   "module": "sha256-Tc0ccQZg6MO/94RWwObs80l2DNNmmeti6/cGoy3TE68=",
+   "pom": "sha256-etG4cRNQ91ARjhARszuRnTEgxtTs5HmBYYuLrIZ4pAs="
   },
   "org/jetbrains/intellij/deps#trove4j/1.0.20200330": {
    "jar": "sha256-xf1yW/+rUYRr88d9sTg8YKquv+G3/i8A0j/ht98KQ50=",
    "pom": "sha256-h3IcuqZaPJfYsbqdIHhA8WTJ/jh1n8nqEP/iZWX40+k="
   },
-  "org/jetbrains/kotlin#compose-compiler-gradle-plugin/2.1.10": {
-   "module": "sha256-EJRNxHIdvSYWmhmlJ0udD/3Sj14hmefh5UMYW26Yigs=",
-   "pom": "sha256-Ie6/VD2madsZsDqGjhWbqJpouREV31NZXuNRk3g3S8Q="
+  "org/jetbrains/kotlin#compose-compiler-gradle-plugin/2.1.20": {
+   "module": "sha256-LBPSZp00NWUMcd8t8VDbTl8QAZKj6B6XnnUrTeCVcxA=",
+   "pom": "sha256-AudGCweKYIs9brqmIBbZi5cSPtITgU7QorGL2r2+UzU="
   },
-  "org/jetbrains/kotlin#compose-compiler-gradle-plugin/2.1.10/gradle85": {
-   "jar": "sha256-778emboKZUK2OxEWKrQYYx750rF+eX0Yz6KH1yl+Fjo="
+  "org/jetbrains/kotlin#compose-compiler-gradle-plugin/2.1.20/gradle85": {
+   "jar": "sha256-CpCRRspmOsVVe9Gcwyum7Cbk6Wf11fDpU8iImxe3n3g="
+  },
+  "org/jetbrains/kotlin#fus-statistics-gradle-plugin/2.1.20": {
+   "module": "sha256-6NVkojvCA3s++xxbAP+3SuRPmXJFd+L8jYf/u8nLn7U=",
+   "pom": "sha256-oRA6cKb4/8EITdwIGyS6smpWRJcvnM0UG4mU2fUFRHg="
+  },
+  "org/jetbrains/kotlin#fus-statistics-gradle-plugin/2.1.20/gradle85": {
+   "jar": "sha256-ZnTyl1XTJq3cdWov3Kvyu2AvAABKDtLbZp2j306EgAY="
   },
   "org/jetbrains/kotlin#kotlin-assignment-compiler-plugin-embeddable/2.0.21": {
    "jar": "sha256-VNSBSyF3IXiP2GU5gSMImi/P91FQ17NdjnMKI34my9E=",
@@ -3037,110 +3082,106 @@
    "jar": "sha256-cLmHScMJc9O3YhCL37mROSB4swhzCKzTwa0zqg9GIV0=",
    "pom": "sha256-qNP7huk2cgYkCh2+6LMBCteRP+oY+9Rtv2EB+Yvj4V0="
   },
-  "org/jetbrains/kotlin#kotlin-build-common/2.1.10": {
-   "jar": "sha256-mXapS/X6gXTrOY+3Y0u59GUuBVfJhzfLJi7qUKPg4l8=",
-   "pom": "sha256-zo5bvGb+sXKAsxWzo1WjgeB84qxe1/PVYBeye9RkAwM="
-  },
-  "org/jetbrains/kotlin#kotlin-build-statistics/2.1.10": {
-   "jar": "sha256-8XMePfcMSH0QB0tGAGQpLY99xwQj1IVkGN2Sb6DaXYM=",
-   "pom": "sha256-qU9wshjcayKAYaLTq+ERNpMejI9onWsCh8T85Xfb9CM="
+  "org/jetbrains/kotlin#kotlin-build-statistics/2.1.20": {
+   "jar": "sha256-TSjxg6dsMKjKwg56P6hwVMLdHbiGSzyc04nhjdmX0x4=",
+   "pom": "sha256-OR9tc0uDTJG3qAHiI638c2tYDb3ODxOafkvUdknATKM="
   },
   "org/jetbrains/kotlin#kotlin-build-tools-api/2.0.21": {
    "jar": "sha256-j8orSvbEzyRWXZp/ZMMXhIlRjQSeEGmB22cY7yLK4Y4=",
    "pom": "sha256-zL2XaTA2Y0gWKVGY5JRFNPr7c9d4+M1NQ588h7CQ9JQ="
   },
-  "org/jetbrains/kotlin#kotlin-build-tools-api/2.1.10": {
-   "jar": "sha256-JXFnlQAsewLbzOUQyZFvrn6UaFxIePT3vzxNA+yRqr4=",
-   "pom": "sha256-nGYMBDRvBWBfxozxgDeda3yDTnO3moOZoNy3Rthah00="
+  "org/jetbrains/kotlin#kotlin-build-tools-api/2.1.20": {
+   "jar": "sha256-Uzw2yzYubtLRX1hzLn9MbSvtXJ1RebiXvEsJ0W1gU3c=",
+   "pom": "sha256-kn9h95cmHFnktTEDFNaf1KOrjvT3A596UyYHXEKkFzo="
   },
   "org/jetbrains/kotlin#kotlin-build-tools-impl/2.0.21": {
    "jar": "sha256-um6iTa7URxf1AwcqkcWbDafpyvAAK9DsG+dzKUwSfcs=",
    "pom": "sha256-epPI22tqqFtPyvD0jKcBa5qEzSOWoGUreumt52eaTkE="
   },
-  "org/jetbrains/kotlin#kotlin-build-tools-impl/2.1.10": {
-   "jar": "sha256-ZWZ1x/B9nL28lPCY80lTVx7j7Px7w+JXqAfzgHn6SGk=",
-   "pom": "sha256-bBzPBAe3L8cRem+iGpzPQzX6qfd/f6YMmpcOogWaOSA="
+  "org/jetbrains/kotlin#kotlin-build-tools-impl/2.1.20": {
+   "jar": "sha256-bpSJbjIWA+O/6J/vAkeORNHWSj0l1J0GlIkv/AHGCs8=",
+   "pom": "sha256-EPseNeDocGdH6Og+ro+LQ0BrpmTkIB7J38ua99prQro="
   },
   "org/jetbrains/kotlin#kotlin-compiler-embeddable/2.0.21": {
    "jar": "sha256-n6jN0d4NzP/hVMmX1CPsa19TzW2Rd+OnepsN4D+xvIE=",
    "pom": "sha256-vUZWpG7EGCUuW8Xhwg6yAp+yqODjzJTu3frH6HyM1bY="
   },
-  "org/jetbrains/kotlin#kotlin-compiler-embeddable/2.1.10": {
-   "jar": "sha256-OW8ohW8P1wQyCBk5jVlZp4G98iWy3CrALNUkhELr1bg=",
-   "pom": "sha256-bec+IDkYqNyV/5qm5l9QIn2eCFPuh1y0o3I8YDz285I="
+  "org/jetbrains/kotlin#kotlin-compiler-embeddable/2.1.20": {
+   "jar": "sha256-xUoAcYyMDj7oWL9Cdxx/QBxePBc4hh4Y6VNjcQQvobM=",
+   "pom": "sha256-InQE6sbYCbwNlN74kzbf332afVOHkqI01Svbr8Kuha8="
   },
   "org/jetbrains/kotlin#kotlin-compiler-runner/2.0.21": {
    "jar": "sha256-COYFvoEGD/YS0K65QFihm8SsmWJcNcRhxsCzAlYOkQQ=",
    "pom": "sha256-+Wdq1JVBFLgc39CR6bW0J7xkkc+pRIRmjWU9TRkCPm0="
   },
-  "org/jetbrains/kotlin#kotlin-compiler-runner/2.1.10": {
-   "jar": "sha256-xC0ODpzkT1zzRP8lJoetKvPt3lhGlQAQI5TRN1E8gq8=",
-   "pom": "sha256-I49shzgP13Q28GBf5yJU7cUFUty5MoLbKFahQZT4s4A="
+  "org/jetbrains/kotlin#kotlin-compiler-runner/2.1.20": {
+   "jar": "sha256-3jtUI9j7+G6ivRM01AG8SqhOKOxIlFlS0RwAsQsUArY=",
+   "pom": "sha256-xgNdI3KARTSALDfOVU6MjLqq6EUUp7rWzAlkJNjySUU="
   },
-  "org/jetbrains/kotlin#kotlin-compose-compiler-plugin-embeddable/2.1.10": {
-   "jar": "sha256-L8kYIKTxgZPJkHos4mE78cU18lXOVGzKj24kJK7N6oE=",
-   "pom": "sha256-1crkb37CM+6qGkKGxc1NDqRF1thqMbpZycYbwdTzSm8="
+  "org/jetbrains/kotlin#kotlin-compose-compiler-plugin-embeddable/2.1.20": {
+   "jar": "sha256-z4dQOryWkU8WnJ7WHTCgl1eMJrDaJmb90XLsfP8vrF0=",
+   "pom": "sha256-9CTFzFuaSpzOgM4GY2kMA4jf9yPI8fQ4vdk0q2F5JYA="
   },
   "org/jetbrains/kotlin#kotlin-daemon-client/2.0.21": {
    "jar": "sha256-Nx6gjk8DaILMjgZP/PZEWZDfREKVuh7GiSjnzCtbwBU=",
    "pom": "sha256-8oY4JGtQVSC/6TXxXz7POeS6VSb6RcjzKsfeejEjdAA="
   },
-  "org/jetbrains/kotlin#kotlin-daemon-client/2.1.10": {
-   "jar": "sha256-zxinYYIDWuLUjoJZllBSTh4VHnND6KsP0G0GB8QUXNE=",
-   "pom": "sha256-S3sZUpiHwl0qCtdvAWO2k1qrzzRWQyCDOigoQqZJEKA="
+  "org/jetbrains/kotlin#kotlin-daemon-client/2.1.20": {
+   "jar": "sha256-NjCjAYLGNXDrUZrmWqqUGSF9utCBT+3kLI3ecERlpMY=",
+   "pom": "sha256-+qpgvkJw6RSbWUOSZjlhkr60f/XjpAmF3u3FTlkXItI="
   },
   "org/jetbrains/kotlin#kotlin-daemon-embeddable/2.0.21": {
    "jar": "sha256-saCnPFAi+N0FpjjGt2sr1zYYGKHzhg/yZEEzsd0r2wM=",
    "pom": "sha256-jbZ7QN1gJaLtBpKU8sm8+2uW2zFZz+927deEHCZq+/A="
   },
-  "org/jetbrains/kotlin#kotlin-daemon-embeddable/2.1.10": {
-   "jar": "sha256-fvo/pbcG6xvbzapHYWRRm58JwtwWgAGUNTSNOc4kvh0=",
-   "pom": "sha256-MAw4DKEU2HmZEG78T5kRDHrEKxm2utmiSFiwLGzIvbA="
+  "org/jetbrains/kotlin#kotlin-daemon-embeddable/2.1.20": {
+   "jar": "sha256-2eg98dhHogG6PAFqeGztCRvpUDmX0J9qnPF5buSJ83Q=",
+   "pom": "sha256-sdOMCv1uHRXEjBxdFWzmBXj0MxNr7FI/TrGZ968/gik="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-annotations/2.1.10": {
-   "jar": "sha256-hhPV1T4x5SeS3qFerN2V6F6SSE3AMtZaC4D8OrCiaDo=",
-   "pom": "sha256-gToJLb+aST/lrRx1zy00r3eQYnETzrVkLvSE2PE7kP8="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-annotations/2.1.20": {
+   "jar": "sha256-sk9SbQ3++wKWrg9Ks2L51soCV3JcwnMIOprjN+ooJn0=",
+   "pom": "sha256-wKs06ffQCv3LIv0D5S6PhZpGR9lY4Lh7fQzSY0QWOlo="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-api/2.1.10": {
-   "jar": "sha256-rhutPDYWMMZrRBwN6CPI1nLsPSSaw9i2ltH06TaNJno=",
-   "module": "sha256-qfypH2qYul//RE/ydG2QsMfGiVyekxnCyUmbU+pmNds=",
-   "pom": "sha256-GlNAFMLCXyWMs7i+xds8pUcB5iG7xUmp4QG2lH4mHaw="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-api/2.1.20": {
+   "jar": "sha256-fjYZlm/jid9IV59DsY8sCwc2llWZFTd8lELrqM+7+/Y=",
+   "module": "sha256-AsJsJlASRw1yrc3buCTSOOayieEAzUu/moJ1Cj1Jv8A=",
+   "pom": "sha256-t02/6klcg6xWRwS6qDmk56W3kRiMj3llbJwZ3XfeLxg="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-api/2.1.10/gradle85": {
-   "jar": "sha256-rhutPDYWMMZrRBwN6CPI1nLsPSSaw9i2ltH06TaNJno="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-api/2.1.20/gradle85": {
+   "jar": "sha256-fjYZlm/jid9IV59DsY8sCwc2llWZFTd8lELrqM+7+/Y="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-idea-proto/2.1.10": {
-   "jar": "sha256-0vcj8UlcfYLj1mbhAKYRAExZKh2NO1zTLmlr6QrILn4=",
-   "pom": "sha256-mnIVKRX/eLdKTOvB3OFLk4UPnTEsPPSreRYQ/sdTmFY="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-idea-proto/2.1.20": {
+   "jar": "sha256-6vELILujkjoH+PsYL7jNVlaZ4Vfuc9Elma8fXKuiUEA=",
+   "pom": "sha256-PdYeaTbcUQBs5MN+/+Q+/hQAuEHgnsSx7kqU9rkZOCo="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-idea/2.1.10": {
-   "jar": "sha256-Gn6NQPVJhknnsZleh71zUEh1JUrZytCTuGuBNH6AFRw=",
-   "module": "sha256-+ZK7mjYrAOahF6ugQe7EDYP2hPYw3hMA+t8v2jClYdE=",
-   "pom": "sha256-IY9nplnGzjz9BR+nSbQVLjLlMTssO1Me4XGRtFN2FJk="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-idea/2.1.20": {
+   "jar": "sha256-APb4Q6vJMNDGGrtOPjAsjRd2EpH5srwlhv4SsMuXXq0=",
+   "module": "sha256-td7wBfIpohsq1pJt9wjPhLqe+8TsGcY16/5baTcx2wg=",
+   "pom": "sha256-CjCxRdSY1H2yVdDUzWp3hMXx+QyL+YgsupWCKjvzMHA="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-model/2.1.10": {
-   "jar": "sha256-ZM7lN+LvqAjIr0rCdZHIRfCGHFH7oNBk29dLpN7dg84=",
-   "module": "sha256-RVHiwEMx4WWf25kNvN2ZYG2HNLWkCN8KezuFuMKYTXA=",
-   "pom": "sha256-ijsc4TMDkoEFIUEhBHANqfxhYd50COmp1LZFg4p+EwM="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-model/2.1.20": {
+   "jar": "sha256-1jf7pHCzv3E7CmXmcXrV3QOocl/MlFMCiUc6smtC6Cs=",
+   "module": "sha256-WJm5fnqbFx5sBeVJziqbo8ddJZMVnUsrAVZkFLVoUWo=",
+   "pom": "sha256-18CRV8ehutuNrk6Jv54N9FRbBM0DqqQJZqJm87hG0sM="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin/2.1.10": {
-   "module": "sha256-E2mm+exHB1Vh3Cc1x7sd6MmZLZFULnaYkJPb+Fv0mKY=",
-   "pom": "sha256-wt7LThQ0Um66OKV4EKQzWITQsAxy12kSwzKpVWak35A="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin/2.1.20": {
+   "module": "sha256-6Ue1RPTNCcFQr9h5G70yoxN92uMEWn1TlL6lCaq5bFc=",
+   "pom": "sha256-H2OowlwTZmlled2VLz639CoKSns/avaRpIIjEwb82sk="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin/2.1.10/gradle85": {
-   "jar": "sha256-jCaugsJNq9Mn2HfSLsNW8md9zdYnFxJ2a2PxNeTdyqI="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin/2.1.20/gradle85": {
+   "jar": "sha256-+wFuZDtY4Koq7IkRDq8U54s3aMFX8lQ0V5X9aqEEk+s="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugins-bom/2.1.10": {
-   "module": "sha256-aN0fMZG0eiTJtyPop9+DbucnRZuw6G09x6H164hK1sY=",
-   "pom": "sha256-062RriLdACJzgzmvHvQMFC/THz4XpI9VsIZEQytA7Ck="
+  "org/jetbrains/kotlin#kotlin-gradle-plugins-bom/2.1.20": {
+   "module": "sha256-IF4RacYovsBfHVnkTTIJFSiun9U6fjPsVDvO/bEojeY=",
+   "pom": "sha256-Y5ymx2U+Gp2pXfKjuuJsy3AcA6/VjHl6tr9vJV9kwwE="
   },
-  "org/jetbrains/kotlin#kotlin-klib-commonizer-api/2.1.10": {
-   "jar": "sha256-G+wqyVJiA0voFoeToFQU7lYozB4oxIeyXV+XSc5y2ls=",
-   "pom": "sha256-+k+PHiJyweeF4c2eVOiyLq00B4a8x0uKx2C2MzUDVrY="
+  "org/jetbrains/kotlin#kotlin-klib-commonizer-api/2.1.20": {
+   "jar": "sha256-EyGYEVmGCVkEsMsB76rh2BJJZB75FJ4Fs0T4ZKrpdfQ=",
+   "pom": "sha256-LZayVvD8kesSvOtuR2HhPXAf8TU/BZL8VymI2uai0Zs="
   },
-  "org/jetbrains/kotlin#kotlin-native-utils/2.1.10": {
-   "jar": "sha256-L8Behn3ERw9lhR0WJjSY+xfdyxglErg9FeF4gVngomo=",
-   "pom": "sha256-lhBo1LVVnBlUAEVoCRoJUJdsZVz391Fh9v4kIqy12rQ="
+  "org/jetbrains/kotlin#kotlin-native-utils/2.1.20": {
+   "jar": "sha256-pyVic6u53yI1kk2A/dNtZ4tFhGfDB2xmhRxCQ3vdPGY=",
+   "pom": "sha256-1Gec6AsERY5fzL1pteMUvxwMFnmH4EOVRv3+z7U+M0Y="
   },
   "org/jetbrains/kotlin#kotlin-reflect/1.6.10": {
    "jar": "sha256-MnesECrheq0QpVq+x1/1aWyNEJeQOWQ0tJbnUIeFQgM=",
@@ -3166,52 +3207,52 @@
    "jar": "sha256-nBEfjQit5FVWYnLVYZIa3CsstrekzO442YKcXjocpqM=",
    "pom": "sha256-lbLpKa+hBxvZUv0Tey5+gdBP4bu4G3V+vtBrIW5aRSQ="
   },
-  "org/jetbrains/kotlin#kotlin-script-runtime/2.1.10": {
-   "jar": "sha256-4kTA5/ZkERdV8ubpd4Ybcabro7T0UWJwSDPkbfqIOug=",
-   "pom": "sha256-zSWhAsEny99KW5n1M2pYSwyNR1zPzDUCya2LpelH2zc="
+  "org/jetbrains/kotlin#kotlin-script-runtime/2.1.20": {
+   "jar": "sha256-rkOX+7OqKhraCSkOdTu6maQRRUiXfDEVUmuZWPTLGgQ=",
+   "pom": "sha256-D4O1qQFWxhpv8QlVey2YjicQ7j++n0pCV6bqDYdIw9Y="
   },
   "org/jetbrains/kotlin#kotlin-scripting-common/2.0.21": {
    "jar": "sha256-+H3rKxTQaPmcuhghfYCvhUgcApxzGthwRFjprdnKIPg=",
    "pom": "sha256-hP6ezqjlV+/6iFbJAhMlrWPCHZ0TEh6q6xGZ9qZYZXU="
   },
-  "org/jetbrains/kotlin#kotlin-scripting-common/2.1.10": {
-   "jar": "sha256-R3VyCGt1QtldsIyGY3rA7bm/DWsiq5uhNA5BoEiUEHk=",
-   "pom": "sha256-D/eXewgtbVneBV+q/2ACZVjJxZxllzsDnRG3i0SvEko="
+  "org/jetbrains/kotlin#kotlin-scripting-common/2.1.20": {
+   "jar": "sha256-X9v2rnIjfOM11gPrEsSbCbycGjPAwB8dYud/8zZjzvs=",
+   "pom": "sha256-H3dwkEXdkF63UFqUKA037HV/CHCc/p86dKunO7+Z95s="
   },
   "org/jetbrains/kotlin#kotlin-scripting-compiler-embeddable/2.0.21": {
    "jar": "sha256-JBPCMP3YzUfrvronPk35TPO0TLPsldLLNUcsk3aMnxw=",
    "pom": "sha256-1Ch6fUD4+Birv3zJhH5/OSeC0Ufb7WqEQORzvE9r8ug="
   },
-  "org/jetbrains/kotlin#kotlin-scripting-compiler-embeddable/2.1.10": {
-   "jar": "sha256-SeX8hK2b5s5TGUZrOKFxfUGh4jDZ4k2yb6xIse6sSo0=",
-   "pom": "sha256-isI7V2FoDl5lZHicZMvxEP5JWXp3JNqGQCRTLfUNrco="
+  "org/jetbrains/kotlin#kotlin-scripting-compiler-embeddable/2.1.20": {
+   "jar": "sha256-PU93KyOEFGUAF+l0YiVrfE1e36EBPL9Ud1c+sawuKIQ=",
+   "pom": "sha256-D/9/8dO/qczj77tNs4mJwmilHrZ/ge/QMRuKZGGLhak="
   },
   "org/jetbrains/kotlin#kotlin-scripting-compiler-impl-embeddable/2.0.21": {
    "jar": "sha256-btD6W+slRmiDmJtWQfNoCUeSYLcBRTVQL9OHzmx7qDM=",
    "pom": "sha256-0ysb8kupKaL6MqbjRDIPp7nnvgbON/z3bvOm3ITiNrE="
   },
-  "org/jetbrains/kotlin#kotlin-scripting-compiler-impl-embeddable/2.1.10": {
-   "jar": "sha256-16kVX3BT+b4c4TX5/8QW4RaLsj0VCeslYoVHP9Of/4A=",
-   "pom": "sha256-FkJ9B0RZDHhkH9RywRNEvkBbBcA8CNmnIES/7djRzMg="
+  "org/jetbrains/kotlin#kotlin-scripting-compiler-impl-embeddable/2.1.20": {
+   "jar": "sha256-9mXXCxoIN/86Dve+xPxdn+1n6nXkaX3hWOtR8epQHD8=",
+   "pom": "sha256-tjmuINh6gV4wTd0goOTEk34Ttfx6Qme14VwOWQIphmU="
   },
   "org/jetbrains/kotlin#kotlin-scripting-jvm/2.0.21": {
    "jar": "sha256-iEJ/D3pMR4RfoiIdKfbg4NfL5zw+34vKMLTYs6M2p3w=",
    "pom": "sha256-opCFi++0KZc09RtT7ZqUFaKU55um/CE8BMQnzch5nA0="
   },
-  "org/jetbrains/kotlin#kotlin-scripting-jvm/2.1.10": {
-   "jar": "sha256-lUZtpQ9CjAG9g2WE0wxVpomGHJOz2Xd4dKY2PRnPLdw=",
-   "pom": "sha256-/+onoApjoxX6ZoDQckI0xttuSJO4uGA6UmuNYuW+jc0="
+  "org/jetbrains/kotlin#kotlin-scripting-jvm/2.1.20": {
+   "jar": "sha256-afRXrKuYNkwOtXjEl+DDypMLjPuCvndASdoEzeOAh/c=",
+   "pom": "sha256-PERTORE37EVcdL5Jb3HZpJhpbSVJvmT1mmBkfO7iVT0="
   },
-  "org/jetbrains/kotlin#kotlin-serialization-compiler-plugin-embeddable/2.1.10": {
-   "jar": "sha256-wmiXj3IPHb45b0y40mVpQCFcHAcoIDjlm4R0wKOENog=",
-   "pom": "sha256-trVmGJG3SPEroZBMacUIoFm2HH2cg+CnVbvfmOTYrhs="
+  "org/jetbrains/kotlin#kotlin-serialization-compiler-plugin-embeddable/2.1.20": {
+   "jar": "sha256-5pZQZxDSxI0BfMiczB6kkQF5lXcJK3Ah/q2pX/Yv1X8=",
+   "pom": "sha256-Al1rBx59fPPsennw0/5He9Ydveir9ZbYn41DL3wBmCU="
   },
-  "org/jetbrains/kotlin#kotlin-serialization/2.1.10": {
-   "module": "sha256-lOQv7nHHGThWVRVaL6igF3tPvp0aqI4IGhJZXWIYo4s=",
-   "pom": "sha256-fCvTT2DXq7Vr6LoRPwIavOlj0o81OMRhEERIAOuKkQY="
+  "org/jetbrains/kotlin#kotlin-serialization/2.1.20": {
+   "module": "sha256-OMZPybedsk2Y415NutDvDjOxdsKXSTE8c7k6D5bCIgs=",
+   "pom": "sha256-Ffv0qiQBTCr6vmXjwzrY39LYocR8z5dsBbqKNqGou0I="
   },
-  "org/jetbrains/kotlin#kotlin-serialization/2.1.10/gradle85": {
-   "jar": "sha256-MWCNdmHGw/o91kfXUR8ajloLrK8WdM16GJOWZQP0lWs="
+  "org/jetbrains/kotlin#kotlin-serialization/2.1.20/gradle85": {
+   "jar": "sha256-rNawwcN18ocop1LMbI0itREnbFT1DZcb7UM957K9qjI="
   },
   "org/jetbrains/kotlin#kotlin-stdlib-common/1.6.10": {
    "pom": "sha256-91ryF83Y3Z4HseDgGAhKMgkqCRo5C3P+qmV+xE5c8JQ="
@@ -3224,9 +3265,9 @@
    "module": "sha256-b134r2M2AKa5z7D8x2SvPVEZ83Zndne5G2rugWsdMKs=",
    "pom": "sha256-X0As+413MZW5ZwUBJMnom1+EsXJGThiUkpeJv1xMLyk="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib-common/2.1.10": {
-   "module": "sha256-fgul3UlZnOJ2woa+M0hY8lEoSiD3bbm8D12g+8mbtfU=",
-   "pom": "sha256-u8xfrT9+3ktGnUnbpsA+GZMTNlW16BcTteahvt0c60I="
+  "org/jetbrains/kotlin#kotlin-stdlib-common/2.1.20": {
+   "module": "sha256-lNCtKyMZuFxANRz57nB32hLdOFA5LmzxCj/oFZ+8c/c=",
+   "pom": "sha256-1iLjAAVmBil0Qmj6iRKPt97U1C4XTOsIH2f3BWrJqLs="
   },
   "org/jetbrains/kotlin#kotlin-stdlib-jdk7/1.3.72": {
    "pom": "sha256-nVoT2avDNEXhNm0livCnfkLwGUWs73wJF7nVOYVOL84="
@@ -3242,13 +3283,13 @@
    "jar": "sha256-t5eaeqyUBV8Nnx/TtHzl/+HLYDKoQrqfvnGG8IUokXg=",
    "pom": "sha256-wRB08MiYqYuGPGFEcdQ409+Soewzgqbjf5NdfXGVS1o="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib-jdk7/1.9.24": {
-   "jar": "sha256-tmmbhQugeJ8ukEJ5zYvce+qRMP/RV826AB/HQl2KR7c=",
-   "pom": "sha256-RYapN9W8vDqzBCwECaHHKWFLy6PHpylvJS1ibuNzh9Q="
+  "org/jetbrains/kotlin#kotlin-stdlib-jdk7/2.1.0": {
+   "jar": "sha256-/epsQgNyT0Lo5kvvLwv3kSnM0d8e3xzP/cIt599JjHY=",
+   "pom": "sha256-BvvBTssUoK9HtaP400dj9JM9XLpaPSRQRb/i8r25Gx4="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib-jdk7/2.0.21": {
-   "jar": "sha256-cS9IB2Dt7uSKhDaea+ifarUjdUCLsso74U72Y/cr7jE=",
-   "pom": "sha256-TXE+dTi5Kh15cX6nHPHQI1eoThFFDEbLkuMgee40224="
+  "org/jetbrains/kotlin#kotlin-stdlib-jdk7/2.1.10": {
+   "jar": "sha256-L4dvs1tz2YBuyFAHAyZavL1ap8PIH0GiylSoVahkmzQ=",
+   "pom": "sha256-6yvOL/52LUQE2Or+lYF3XLxbkLsfl/0xZLpyJRfTvsY="
   },
   "org/jetbrains/kotlin#kotlin-stdlib-jdk8/1.5.10": {
    "pom": "sha256-BtEZ8p4iMjNxAX2mfRDHShVrFfINnIIRalf+4UVMbGg="
@@ -3264,13 +3305,13 @@
    "jar": "sha256-pZ+iT98f+1lLrs2/D9EAEPl3zqECNtSH/jRkl3pzd/o=",
    "pom": "sha256-ZNWY3YjiUEZnMeIDBKtvBsu7urfuMitHA7a1n4gcT5I="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib-jdk8/1.9.24": {
-   "jar": "sha256-W1u/s+EYS14TMXw9QiN/okrdRDsud4GWHuozTbE2rbE=",
-   "pom": "sha256-BuBt70n5aq9uXD7EKDauWdbi2mJUcAkUKBZ1Z53J8qU="
+  "org/jetbrains/kotlin#kotlin-stdlib-jdk8/2.1.0": {
+   "jar": "sha256-I408fkkvEZtQ2hwiVG3XYkYuVfIkCWEfXlPdd2Jc1UQ=",
+   "pom": "sha256-52K4xFaQropqNd9YT1S+nJ2mWIXmGpBUJq6vylk34c4="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib-jdk8/2.0.21": {
-   "jar": "sha256-FcjArLMRSDwGjRaXUBllR0tw39gKx5WA7KOgPPUeSh0=",
-   "pom": "sha256-MQ1tXGVBPjEQuUAr2AdfyuP0vlGdH9kHMTahj+cnvFc="
+  "org/jetbrains/kotlin#kotlin-stdlib-jdk8/2.1.10": {
+   "jar": "sha256-sJJg6kgo3Gz8Z9JhJ9rOOK4ru+ilZdLQKXJegcLSWOw=",
+   "pom": "sha256-YGyBfFx/1hFnDVWVK1dz+lxo8OPNJyelXe07GzzKLYc="
   },
   "org/jetbrains/kotlin#kotlin-stdlib/1.9.0": {
    "jar": "sha256-Na7/vi21qkRgcs7lD87ki3+p4vxRyjfAzH19C8OdlS4=",
@@ -3290,50 +3331,50 @@
    "module": "sha256-gf1tGBASSH7jJG7/TiustktYxG5bWqcpcaTd8b0VQe0=",
    "pom": "sha256-/LraTNLp85ZYKTVw72E3UjMdtp/R2tHKuqYFSEA+F9o="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib/2.1.10": {
-   "jar": "sha256-XyrByo3Is3o/QxTnFtNpaevwInp1GB0yaZ0Kj2RbHCE=",
-   "module": "sha256-jSwdcXxzVG1WOC0TbIZQtZpxWZQBciY4GJNKzkTLBI0=",
-   "pom": "sha256-SSISHT8LxgzkB/Ny3kLQKgt+lOddDD0VCLaDVyHySe8="
+  "org/jetbrains/kotlin#kotlin-stdlib/2.1.20": {
+   "jar": "sha256-G8x06M6E4sJeqv3hDxJINJzOMGK242l4y+7GENsekwo=",
+   "module": "sha256-VdKW5FRF9siGmbCJZwbqlVCvh62Uhz3BO2W+u9VmCm8=",
+   "pom": "sha256-Z1DheZ7lAgd9rlw9WZeW9mdgb2DTXpXLeQRI3HkStAs="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib/2.1.10/all": {
-   "jar": "sha256-p0EvZtcbzSchw5gweXL7tflAn5RWQ+7gXRCAsomjOcs="
+  "org/jetbrains/kotlin#kotlin-stdlib/2.1.20/all": {
+   "jar": "sha256-geB9406Esp4U8/3vkC9LxM8dXalZuGffaD++HMVM4eE="
   },
-  "org/jetbrains/kotlin#kotlin-tooling-core/2.1.10": {
-   "jar": "sha256-QXbGEgmMuS3zikhf+LEKqiSrtAD2ENSPUIiusHyAAsg=",
-   "pom": "sha256-o9KW5sNBKQy36ihbNCnXjSwiEtow339G2UcV80D1JJ4="
+  "org/jetbrains/kotlin#kotlin-tooling-core/2.1.20": {
+   "jar": "sha256-tPu1I+hmLUqEUbmjap5/1D9jfLDNapueNoFxlmXavY0=",
+   "pom": "sha256-PO8cS3yC7KjMAcMMrt0VSQWeZfL51BYsjJ13+6JBMXY="
   },
-  "org/jetbrains/kotlin#kotlin-util-io/2.1.10": {
-   "jar": "sha256-RLWV7VtKEqqn3Wv4zYtWA+Eu3U0ykhkRPlJoX4xD7co=",
-   "pom": "sha256-yjmmo1CjkEEvKF9UWcl5rbkkkIeTBkmOTjdYwxLT+is="
+  "org/jetbrains/kotlin#kotlin-util-io/2.1.20": {
+   "jar": "sha256-gqOymmEdR85jSuLmxQnN4qhvlLI7hr4whk6z1Lj+jn4=",
+   "pom": "sha256-eSQnftICC4UQ1F8N0QgREmVoEDAH2D+ZcfwYRmC9hKM="
   },
-  "org/jetbrains/kotlin#kotlin-util-klib-metadata/2.1.10": {
-   "jar": "sha256-obxgwmV1SpF06sB7JG7jtsyz4nhWoS8OXtAaJoc6DF4=",
-   "pom": "sha256-r0E3VoZzMQsOlRpGSN0JqJuY5cI5Cl2O7p5Hb7tCRT8="
+  "org/jetbrains/kotlin#kotlin-util-klib-metadata/2.1.20": {
+   "jar": "sha256-8tXmhHFbkgtghJaObDPIuwWwtrl5GYAOLyIdlBgkDH0=",
+   "pom": "sha256-hCdVuVwx20vbks9tQshUGhcB+ivc8lIahwa8sDKgoZc="
   },
-  "org/jetbrains/kotlin#kotlin-util-klib/2.1.10": {
-   "jar": "sha256-wfBzMVzvkLaPI+vtaEfWfxny+ALR3URtNkTBryhAKHY=",
-   "pom": "sha256-aXGWCNsaiYCD5kOr5GR7lS471tQKxS74Gn8xZswO34A="
+  "org/jetbrains/kotlin#kotlin-util-klib/2.1.20": {
+   "jar": "sha256-/3nFsObkLZIOuxx2uhDMLdvyJOgFZFqO6sreSRbiqs4=",
+   "pom": "sha256-ps3TjXdd/QfQe9FZ00LPegqWg4qH50guIgxjrtluEoA="
   },
-  "org/jetbrains/kotlin/android#org.jetbrains.kotlin.android.gradle.plugin/2.1.10": {
-   "pom": "sha256-C3vagm0mpD0J7bwu4H3ub9XohxpSptvZYuKVgK5Axoo="
+  "org/jetbrains/kotlin/android#org.jetbrains.kotlin.android.gradle.plugin/2.1.20": {
+   "pom": "sha256-JXvkhPBq8+oCGByVbB80qE+Jk8qYaJcnCm9kyYJwy4I="
   },
-  "org/jetbrains/kotlin/jvm#org.jetbrains.kotlin.jvm.gradle.plugin/2.1.10": {
-   "pom": "sha256-ZeQcdCx+bntc5pEXF/23xNIMpDcqFKSYFis2OljR5dA="
+  "org/jetbrains/kotlin/jvm#org.jetbrains.kotlin.jvm.gradle.plugin/2.1.20": {
+   "pom": "sha256-XMuQWnlnFyGMG7Tu2Lsx/GdMWAPN1UwjdT6tOA96EbU="
   },
-  "org/jetbrains/kotlin/kapt#org.jetbrains.kotlin.kapt.gradle.plugin/2.1.10": {
-   "pom": "sha256-DUmjkkxWv9dmrd2/Jhhh8oLUisdzNZ1+bN5mCz6P0Fs="
+  "org/jetbrains/kotlin/kapt#org.jetbrains.kotlin.kapt.gradle.plugin/2.1.20": {
+   "pom": "sha256-e7Pq7I87sqio7jIa0f7S0Cb7l4XCnuMK/aBnafbLiHg="
   },
-  "org/jetbrains/kotlin/multiplatform#org.jetbrains.kotlin.multiplatform.gradle.plugin/2.1.10": {
-   "pom": "sha256-6ijf40gcx4j6xH3MUqH1+YZFN9KxTJ1IdHqv/RbtN/c="
+  "org/jetbrains/kotlin/multiplatform#org.jetbrains.kotlin.multiplatform.gradle.plugin/2.1.20": {
+   "pom": "sha256-crIoRem/OFaVCoPt5avWfYNdp1VM66kwJmGxW2Hj+Ww="
   },
-  "org/jetbrains/kotlin/plugin/compose#org.jetbrains.kotlin.plugin.compose.gradle.plugin/2.1.10": {
-   "pom": "sha256-ogXkMyTJck5KGnUClqKA675KsVbvJyljXdsBvBGuJ2Y="
+  "org/jetbrains/kotlin/plugin/compose#org.jetbrains.kotlin.plugin.compose.gradle.plugin/2.1.20": {
+   "pom": "sha256-XPGdlQfJ8YWYtTgDghmQ1t81fi7Kg+MYceTVAJISz/c="
   },
-  "org/jetbrains/kotlin/plugin/parcelize#org.jetbrains.kotlin.plugin.parcelize.gradle.plugin/2.1.10": {
-   "pom": "sha256-XVC8fUKrUt7z5YlfM7HNJFeNfLx6nexKt8wu7S69OtA="
+  "org/jetbrains/kotlin/plugin/parcelize#org.jetbrains.kotlin.plugin.parcelize.gradle.plugin/2.1.20": {
+   "pom": "sha256-MGUU8Beq0c4LTWfkMm8CXjIp40giXItreso2gyYNI2A="
   },
-  "org/jetbrains/kotlin/plugin/serialization#org.jetbrains.kotlin.plugin.serialization.gradle.plugin/2.1.10": {
-   "pom": "sha256-WNEd7mRzBgHy+guQDSYwXzJrEOmMRyN1BXnjCiPHYRA="
+  "org/jetbrains/kotlin/plugin/serialization#org.jetbrains.kotlin.plugin.serialization.gradle.plugin/2.1.20": {
+   "pom": "sha256-vX6wV+WHgKm/MY5Hv0EFNHfrYGJz8sWTNnIc7UXR+cg="
   },
   "org/jetbrains/kotlinx#atomicfu-jvm/0.23.2": {
    "module": "sha256-9frJHDc6AJjlzK5iIeibtxoUkM9qiUnuNI1G7hyo06Y=",
@@ -3377,6 +3418,9 @@
   "org/jetbrains/kotlinx#kotlinx-coroutines-bom/1.6.4": {
    "pom": "sha256-qyYUhV+6ZqqKQlFNvj1aiEMV/+HtY/WTLnEKgAYkXOE="
   },
+  "org/jetbrains/kotlinx#kotlinx-coroutines-bom/1.8.0": {
+   "pom": "sha256-Ejnp2+E5fNWXE0KVayURvDrOe2QYQuQ3KgiNz6i5rVU="
+  },
   "org/jetbrains/kotlinx#kotlinx-coroutines-core-jvm/1.10.1": {
    "jar": "sha256-BpxZiGMyMOB07A05Mh7DzapFR8SekLqTbGPY/JHIwA0=",
    "module": "sha256-GN1lRl7IDQ5uXXGBi/EZLvSBfPXSASgrW5sbcTrHlpo=",
@@ -3387,6 +3431,11 @@
    "module": "sha256-DZTIpBSD58Jwfr1pPhsTV6hBUpmM6FVQ67xUykMho6c=",
    "pom": "sha256-Cdlg+FkikDwuUuEmsX6fpQILQlxGnsYZRLPAGDVUciQ="
   },
+  "org/jetbrains/kotlinx#kotlinx-coroutines-core-jvm/1.8.0": {
+   "jar": "sha256-mGCQahk3SQv187BtLw4Q70UeZblbJp8i2vaKPR9QZcU=",
+   "module": "sha256-/2oi2kAECTh1HbCuIRd+dlF9vxJqdnlvVCZye/dsEig=",
+   "pom": "sha256-pWM6vVNGfOuRYi2B8umCCAh3FF4LduG3V4hxVDSIXQs="
+  },
   "org/jetbrains/kotlinx#kotlinx-coroutines-core/1.10.1": {
    "jar": "sha256-+uR3HdmHz62rrhKd1/Ylr0DZ5PFKu3/8cuQtzLl7cBA=",
    "module": "sha256-y/1tFz4KXCmGr5U/ixzPKYAqrQnqympOkRQQj4rKyLE=",
@@ -3528,19 +3577,19 @@
    "module": "sha256-C2UuSc1eykX730eSf6dH4dgsU8l8IcBSaozSeSAvyLY=",
    "pom": "sha256-FGqb0rgoDpxfshb2oI9pSq4OYaroqFVB9leDfqf7QcA="
   },
-  "org/jetbrains/skiko#skiko-awt-runtime-linux-x64/0.8.18": {
-   "jar": "sha256-jWPZLGbPlPtqixUoCQA51zQfoopQbx3xEytbS7St/dI=",
-   "pom": "sha256-/5OJLge2yN5cvikxonTv47vhrW5MHkiMhrbOU6zlwHk="
+  "org/jetbrains/skiko#skiko-awt-runtime-linux-x64/0.9.3": {
+   "jar": "sha256-R0VVj+tJMsjTeWdDThkFZqKIWOGWZFKtx6YqBqZ1JJQ=",
+   "pom": "sha256-wJwJ+AJngVUBvcdzzHu48FqKzGdG1O0pWm80D9OVfG0="
   },
-  "org/jetbrains/skiko#skiko-awt/0.8.18": {
-   "jar": "sha256-Y39d4aII8TaKxRtaKGpIJ87IKM1i3aMy3DQAuFQ+JD0=",
-   "module": "sha256-x9JON+j/js4Y7OdEg0Fxcnor1L7z6/hZBlN1in0Bbmo=",
-   "pom": "sha256-yrIp0lDLlzYK12MgQfCHFksKR+d75huz9VRaLWtAlJ8="
+  "org/jetbrains/skiko#skiko-awt/0.9.3": {
+   "jar": "sha256-kAp63H8AoLEldHyoCq1ME1Pwq/6lXZCfL4wqxM5Gp6M=",
+   "module": "sha256-2KBhavQmXtek2j34Q0Womk5tPBliOr0gqj7c5G4CPxo=",
+   "pom": "sha256-+/cXqCz7TVq3itXC7UaUJbx5fvZSr6k0txVWx2lww9Q="
   },
-  "org/jetbrains/skiko#skiko/0.8.18": {
-   "jar": "sha256-ks3ErSZP3c72Szee0JY2IWTN1d5dNFzul09ow5n8iP8=",
-   "module": "sha256-qbGDSU+EVPtX7B//+UyyqL7u3aG3PSjbbrS4+NwKU8s=",
-   "pom": "sha256-ac1xXT+/dr0QV571/D69q1RfiwxFm6iWzcbeoMETzAw="
+  "org/jetbrains/skiko#skiko/0.9.3": {
+   "jar": "sha256-eHVYvjHVPABwTaypgmcmolTNFTeJBYCpIkCXbBjYyAY=",
+   "module": "sha256-X4htM2fHDvUcshc4RKWTdsVSSdv/KoZm2unkSA3VhD0=",
+   "pom": "sha256-+jTdff8ndlOE3WYyQjUsipuW478jruEFUUl7fjybZb4="
   },
   "org/jgrapht#jgrapht-core/1.5.2": {
    "jar": "sha256-36WW6fDQg48bXoHdDNYOOnbCwpCsJaCgKf/eWM9eTBQ=",
@@ -3553,6 +3602,11 @@
    "jar": "sha256-SamJjaN1hlk4jxMzxTzK22+9FCp9GKp7GjNXcJBoQnk=",
    "pom": "sha256-Fge2IOHytOGg9IkQELNJCx+0qD5xOsTTiwjcLGf6PlE="
   },
+  "org/jspecify#jspecify/1.0.0": {
+   "jar": "sha256-H61ua+dVd4Hk0zcp1Jrhzcj92m/kd7sMxozjUer9+6s=",
+   "module": "sha256-0wfKd6VOGKwe8artTlu+AUvS9J8p4dL4E+R8J4KDGVs=",
+   "pom": "sha256-zauSmjuVIR9D0gkMXi0N/oRllg43i8MrNYQdqzJEM6Y="
+  },
   "org/junit#junit-bom/5.10.1": {
    "module": "sha256-IbCvz//i7LN3D16wCuehn+rulOdx+jkYFzhQ2ueAZ7c=",
    "pom": "sha256-IcSwKG9LIAaVd/9LIJeKhcEArIpGtvHIZy+6qzN7w/I="
@@ -3577,10 +3631,6 @@
    "module": "sha256-qxN7pajjLJsGa/kSahx23VYUtyS6XAsCVJdyten0zx8=",
    "pom": "sha256-LtB9ZYRRMfUzaoZHbJpAVrWdC1i5gVqzZ5uw82819wU="
   },
-  "org/junit#junit-bom/5.9.3": {
-   "module": "sha256-tAH9JZAeWCpSSqU0PEs54ovFbiSWHBBpvytLv87ka5M=",
-   "pom": "sha256-TQMpzZ5y8kIOXKFXJMv+b/puX9KIg2FRYnEZD9w0Ltc="
-  },
   "org/jvnet/staxex#stax-ex/1.8.1": {
    "jar": "sha256-IFIlSQVunlCqNe8LRFouR6U9Br4LCpRn1wTiSD/7BJo=",
    "pom": "sha256-j8hPNs5tps6MiTtlOBmaf2mmmgcG2bF6PuajoJRS7tY="
@@ -3655,25 +3705,48 @@
    "jar": "sha256-MCswFgloQV7mzRkHmHE4x1daYxX5tu8Tuf46vIc2eFc=",
    "pom": "sha256-sEv9glJXPUuoEX/BU/QDWXgIa6r1+HCaD+Qzl0g7M48="
   },
+  "org/ow2#ow2/1.5": {
+   "pom": "sha256-D4obEW52C4/mOJxRuE5LB6cPwRCC1Pk25FO1g91QtDs="
+  },
   "org/ow2#ow2/1.5.1": {
    "pom": "sha256-Mh3bt+5v5PU96mtM1tt0FU1r+kI5HB92OzYbn0hazwU="
   },
+  "org/ow2/asm#asm-analysis/9.2": {
+   "jar": "sha256-h4++UhcxwHLRTS1luYOxvq5q0G/aAAe2qLroH3P0M8Q=",
+   "pom": "sha256-dzzBor/BTGxKl5xRoHXAI0oL9pT8Or5PrPRU83oUXxs="
+  },
   "org/ow2/asm#asm-analysis/9.7": {
    "jar": "sha256-e8a8vCE3mUigyMRn+w+GQgbluBj2vAtUaHL1yflBVW8=",
    "pom": "sha256-nDMIDry2Ma5Pd+ti7We/xAy4cujP0Fishj5EXB3Zc98="
   },
+  "org/ow2/asm#asm-commons/9.2": {
+   "jar": "sha256-vkzlMTiiOLtSLNeBz5Hzulzi9sqT7GLUahYqEnIl4KY=",
+   "pom": "sha256-AoJOg58qLw5ylZ/dMLSJckDwWvxD3kLXugsYQ3YBwHA="
+  },
   "org/ow2/asm#asm-commons/9.7": {
    "jar": "sha256-OJvCR5WOBJ/JoECNOYySxtNwwYA1EgOV1Muh2dkwS3o=",
    "pom": "sha256-Ws7j7nJS7ZC4B0x1XQInh0malfr/+YrEpoUQfE2kCbQ="
   },
+  "org/ow2/asm#asm-tree/9.2": {
+   "jar": "sha256-qr+b0jCRpOv8EJwfPufPPkuJ9rotP1HFJD8Ws8/64BE=",
+   "pom": "sha256-9h8+vqVSDd8Z9FKwPEJscjG92KgdesKHZctScSJaw3g="
+  },
   "org/ow2/asm#asm-tree/9.7": {
    "jar": "sha256-YvSzvENgRcGstcO6LY7FVuwzaQk9f10Gx0frBLVtUrE=",
    "pom": "sha256-o06h4+QSjAEDjbQ8aXbojHec9a+EsFBdombf5pZWaOw="
   },
+  "org/ow2/asm#asm-util/9.2": {
+   "jar": "sha256-/1s80zGuipqAR2goDamPUPQk/vI908eIuzIOCMlO5Zg=",
+   "pom": "sha256-3dBpE/FH1wrmjnpuQ1alWzPxTd5hYtv/K9DiiVgfGtI="
+  },
   "org/ow2/asm#asm-util/9.7": {
    "jar": "sha256-N6ZBTTZkGXPxrxBJN8ldbZIbLdtNYSxmxanysT/BQhE=",
    "pom": "sha256-XQFNjIcNSHGCW9LdtVZ7Ie9trI7Ei7uNu0ZbCzor9FI="
   },
+  "org/ow2/asm#asm/9.2": {
+   "jar": "sha256-udT+TXGTjfOIOfDspCqqpkz4sxPWeNoDbwyzyhmbR/U=",
+   "pom": "sha256-37EqGyJL8Bvh/WBAIEZviUJBvLZF3M45Xt2M1vilDfQ="
+  },
   "org/ow2/asm#asm/9.7": {
    "jar": "sha256-rfRtXjSUC98Ujs3Sap7o7qlElqcgNP9xQQZrPupcTp0=",
    "pom": "sha256-3gARXx2E86Cy7jpLb2GS0Gb4bRhdZ7nRUi8sgP6sXwA="
@@ -3711,9 +3784,9 @@
   "org/sonatype/oss#oss-parent/9": {
    "pom": "sha256-+0AmX5glSCEv+C42LllzKyGH7G8NgBgohcFO8fmCgno="
   },
-  "org/tensorflow#tensorflow-lite-metadata/0.1.0-rc2": {
-   "jar": "sha256-LComT4QkmMNtNNKnuRNCSQ2alihiyFuqwazVTsL8ptk=",
-   "pom": "sha256-mk9eVnQ2bBVskDkWYvA+18WXHWqmODLfdKJx2m/4LpY="
+  "org/tensorflow#tensorflow-lite-metadata/0.2.0": {
+   "jar": "sha256-6fGLikHwF+kDPLDthciiuiMHKSzf4l6uNlkj56MdKnA=",
+   "pom": "sha256-D+MTJug7diLLzZx11GeykfAf/jzG4+dmUawFocHHo2A="
   },
   "tv/wunderbox#nativefiledialog/1.0.3": {
    "jar": "sha256-Uylw98VdRF8E5NBaa0Pw6Gdjgi0IrYnkxp4ymdMaDXQ=",
diff --git a/pkgs/by-name/ke/keyguard/package.nix b/pkgs/by-name/ke/keyguard/package.nix
index 19623298cc9a..107a6bd9447f 100644
--- a/pkgs/by-name/ke/keyguard/package.nix
+++ b/pkgs/by-name/ke/keyguard/package.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "keyguard";
-  version = "1.10.1";
+  version = "1.11.0";
 
   src = fetchFromGitHub {
     owner = "AChep";
     repo = "keyguard-app";
-    tag = "r20250226.1";
-    hash = "sha256-yDg3Ge+eI3UPVfvBUzDG1fmthgSaDkOMjPa9v90Bi+U=";
+    tag = "r20250324";
+    hash = "sha256-luuj8bg9XlIrE38RmZzJM1u4TKZAWXtxCMG1rGRjVFk=";
   };
 
   postPatch = ''
