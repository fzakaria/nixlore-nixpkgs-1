From: "Olli Helenius" <liff@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] keyguard: update gradle plugin dependencies
Date: Wed, 12 Feb 2025 16:06:23 +0000
Message-ID: <381494.patch.50f95c6c002d@nixpkgs.nixlore.dev>
In-Reply-To: <381494@nixpkgs.nixlore.dev>
References: <381494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381494/commits/50f95c6c002d4888a431f3299a10337941d06488
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f26a825e8bba322f0862e2cd4c6f86d548637e97)
---
 pkgs/by-name/ke/keyguard/deps.json | 2061 +++++++++++++++-------------
 1 file changed, 1108 insertions(+), 953 deletions(-)

diff --git a/pkgs/by-name/ke/keyguard/deps.json b/pkgs/by-name/ke/keyguard/deps.json
index be2e151a0f94..f558f6d9d41a 100644
--- a/pkgs/by-name/ke/keyguard/deps.json
+++ b/pkgs/by-name/ke/keyguard/deps.json
@@ -27,6 +27,11 @@
    "module": "sha256-yVnjsM3HXBXv4BYF+laqefAz45I44VBji4+r3mqhIaA=",
    "pom": "sha256-1JIDczqm+uBGw6PeTnlu7TR1lXVUhqZCc5iYRHWXULQ="
   },
+  "androidx/annotation#annotation-jvm/1.9.0-rc01": {
+   "jar": "sha256-Mjbh5ExB2jeMGsm1Fb7gUB2NxRKZFGUQCstN/mQFmk4=",
+   "module": "sha256-41/IFJnWEHWoUZua36EZZLOLa9iApdlAL8cPRdYDqJY=",
+   "pom": "sha256-mi6nrqs5zVj0sqj/1cuyUGlkpb9yf4eyJw8II/xI1Jo="
+  },
   "androidx/annotation#annotation/1.3.0": {
    "module": "sha256-lRbCrkQoTqC9PQ6t4O5jiHm3CMvjHjr5K6lsMAYE68M=",
    "pom": "sha256-BJUXxSVqS7yFKfzckMTqrzWBgKwgXJFmB2ffJkZe+7A="
@@ -40,6 +45,10 @@
    "module": "sha256-5jhuha/dhlBE4hZXXkk+05pjpjJb2SU3miFCnDlByLU=",
    "pom": "sha256-txIll07Ah+uWwl72gZ9VscIvUw6FykRrpzX7Zu0E/1w="
   },
+  "androidx/annotation#annotation/1.9.0-rc01": {
+   "module": "sha256-pfrT/iNOfbUWFUmVLda8euGOUUveZrXDwJUKAV8Tte4=",
+   "pom": "sha256-h8QBC6k3N+a2NRlltpZYMBXJ5rWJ+/v0Jfw8KsvuN1k="
+  },
   "androidx/appcompat#appcompat-resources/1.7.0": {
    "module": "sha256-18ygtVPsEJ7yCscK5kOPWE/Gu16yaaf1tAmOAsbWh/k=",
    "pom": "sha256-u/Kluax4kEydp5LhZzF5MnT5X7SmEjBxkUCz4O9za6o="
@@ -81,34 +90,34 @@
    "module": "sha256-sTorfGTA8vNJoZ31EjYO2RemP4lPw94peh/eT7KHVGw=",
    "pom": "sha256-jJ19VEqBvl8eje0qT/R0wn6V1S1Qj1nUeSker3/gM38="
   },
-  "androidx/camera#camera-camera2/1.4.0": {
-   "module": "sha256-drgu7NQwOhjrk/GIkO+iBqZ4bbRA9QTEgjhRy83DJ64=",
-   "pom": "sha256-K+q0XeFlcncn4+U0xXOI5WHUPA6WYWqb+EzbNLOhhYM="
+  "androidx/camera#camera-camera2/1.4.1": {
+   "module": "sha256-hBH6vq8kV2ZmPSnYn6qE+VPeb0WmTP2nqYbD7YCQnIw=",
+   "pom": "sha256-J2Ak0/HekxS/8cpgCAjMwpfr9jOr654FwdEAsHHX0aU="
   },
-  "androidx/camera#camera-core/1.4.0": {
-   "module": "sha256-YhzS8TFlQWPLeWci6brGUre2718uWInyveyK3lrev+c=",
-   "pom": "sha256-kIxHGTVflkb/V2A1BFxYfUT/2KEozDnMkxn3jvex6Rk="
+  "androidx/camera#camera-core/1.4.1": {
+   "module": "sha256-AyxBnCJIqnHzCFUfVuhDtijRD1wDCLW7l2NxCCIsAYc=",
+   "pom": "sha256-a5vkytmz0m7YXDaLGGcysNGEZjm1kjfFXsIluJoYKSU="
   },
-  "androidx/camera#camera-extensions/1.4.0": {
-   "module": "sha256-ynxFG03NNyf2nnQUFDULo9T8q4ZTLdVuXZe4EbH5FrE=",
-   "pom": "sha256-qYJFwM6WPQVNBP0G3wNxjmyeRo0vOJDqNqW5CZAUbSo="
+  "androidx/camera#camera-extensions/1.4.1": {
+   "module": "sha256-wj86YGPdcU55ynTNNArM/GIbXs4TVmqTCt25YKx11sI=",
+   "pom": "sha256-3J3JgrYj05vZGEWKAbs8sOXZPvKzwIUNamKvnmA6+TA="
   },
-  "androidx/camera#camera-lifecycle/1.4.0": {
-   "module": "sha256-ZdPS2POtzpQ4VYFP6fqKXZTb9vQmQJVge9O6ntIAGpw=",
-   "pom": "sha256-xxDllk/kVcjZ9tNHsMLdhL1Jngi+URow4z5HU0AmKZg="
+  "androidx/camera#camera-lifecycle/1.4.1": {
+   "module": "sha256-rGZn0EF56I8AvvlG8dSvdwCD1ewbnlSiHFHmS2Qru9w=",
+   "pom": "sha256-gM8LuX3p+Sy6gBLEWQaO6FzlDwC2IKmpHkM/DWoU3fw="
   },
-  "androidx/camera#camera-video/1.4.0": {
-   "module": "sha256-mRe3EQjOtA+wIaLhCq6JgiryhDqxyENHUGtORuBtGMw=",
-   "pom": "sha256-q6ysRQwBXzE3zctyAwsYUiq4svySo7b1UKAVQ/z2slU="
+  "androidx/camera#camera-video/1.4.1": {
+   "module": "sha256-xd7L80So2sy4RpfGngR290++da2OxIMzJMmpexfqFRE=",
+   "pom": "sha256-WVLLr0I9nnjwJoLRER/m5w+Yd+f16+yJxaDAvxTJEjw="
   },
-  "androidx/camera#camera-view/1.4.0": {
-   "module": "sha256-SGpo2BPphB1W23EWWgvjo3GLQ9xw5ecWDhIUmaPJ1S8=",
-   "pom": "sha256-9y8oiFiMIJat0Od1nc1ae6VSfl7bkqd3h86MFXhOr40="
+  "androidx/camera#camera-view/1.4.1": {
+   "module": "sha256-8LeDHBJwiUIuZJ4NgLA5ZUibkT31TJS5Zopsy2RZQcs=",
+   "pom": "sha256-SbWv35wXUTHOLIdrBpJkdPBFbEw0hTvgaeHPtHJe6Tw="
   },
-  "androidx/collection#collection-jvm/1.4.0": {
-   "jar": "sha256-1c97cmR8eZUHFYj+hwRQ/5yPEn8lPS1IUeFhuAD2euA=",
-   "module": "sha256-IbCwLqaKvkGPPdTk1Ch27PO9mhytpFi0YMrhzZ1Y720=",
-   "pom": "sha256-WSTeoD4BjjIbPXlfI/tmWXJmQDJuCjIHWK5ZpnmStto="
+  "androidx/collection#collection-jvm/1.5.0-alpha03": {
+   "jar": "sha256-o/liws1guFkyk2RkNKEZU9o2CeZftScnFsCi9KvVT7k=",
+   "module": "sha256-Q6GFHO4ZTKIWhCfOHXRUD0JzD2oS445PbZpDRU2MaX0=",
+   "pom": "sha256-sdzqq0cjss1t5SeM2OahTTVqmVwyKGGhxrxaDJHbRvs="
   },
   "androidx/collection#collection/1.0.0": {
    "pom": "sha256-p5E6UnWtaOVV0mEuvowUw2exU+FMpIoYcqZImQIOVO8="
@@ -116,63 +125,63 @@
   "androidx/collection#collection/1.1.0": {
    "pom": "sha256-Z+kGbKSs/cbjzFCCk8MboDmAV/8Rjk9wseGBPJo0VtE="
   },
-  "androidx/collection#collection/1.4.0": {
-   "module": "sha256-L9O1I+gnbAJUxBe2bY5/7MWwuXWvXReK+n9bgTgSz6s=",
-   "pom": "sha256-HNhaZRBlOBpYfuKERMl6sLyQP/CivXObBPIuMcKZoGw="
+  "androidx/collection#collection/1.5.0-alpha03": {
+   "module": "sha256-/L+bJXlOynlorwhslzoHV3YoHQnHoyyoQs/o7JvBb4s=",
+   "pom": "sha256-YCeWmxct0VJRQXHdPyCOLJ+MTYIkHTrnD8HwhtWtED4="
   },
   "androidx/compose#compose-bom/2023.10.01": {
    "pom": "sha256-brBsrckwx2qUp+PRzAYIkCdbYUJ7lpM9YFT09kHrGeE="
   },
-  "androidx/compose#compose-bom/2024.09.03": {
-   "pom": "sha256-TKZnMx2PrMhga+MI04mkwAlNuS2zfdZGmYyLESYNCeY="
+  "androidx/compose#compose-bom/2024.11.00": {
+   "pom": "sha256-E93EicbDc+bl5w8NnzsAXF8fIBw+kGJF3OHNWNFdc7k="
   },
-  "androidx/compose/animation#animation-android/1.7.1": {
-   "module": "sha256-PFi192N3vQUR991Qv2VSPh+eCB7BwqSSRnpVw3x7Blo=",
-   "pom": "sha256-ghqHWnAzbpDRd5LdhVVrFtVqZKBZ6yo6EUuIbUQ4N0s="
+  "androidx/compose/animation#animation-android/1.8.0-alpha03": {
+   "module": "sha256-OkaEc+HUXBAZBfiz0fVHYwQYeV5sNuCx98qEcGntc0Y=",
+   "pom": "sha256-jrp8nHOcYCm/MR4yqirDFSg6r/2jvLFdACeF8pwZC1Y="
   },
-  "androidx/compose/animation#animation-core-android/1.7.1": {
-   "module": "sha256-vPSbnTczVcNwbLdgY5E2G70aDXYLIGLQz8Xo8OSl7N8=",
-   "pom": "sha256-3qGttKv1Q7NLENhsAhDiLxOXM1UevEJNB8oTRDUwrMQ="
+  "androidx/compose/animation#animation-core-android/1.8.0-alpha03": {
+   "module": "sha256-NDy1gaDIV0sCsfRzIxyhG7exNcja+MNJFOQmJgWeAdw=",
+   "pom": "sha256-38kk9Sxf/7VZL/tlYRnKU00Z3HG3klIGKV9pMMZ+C4o="
   },
   "androidx/compose/animation#animation-core/1.5.1": {
    "module": "sha256-zSgNO42/hfJRFTEpzGf5KLySjf5+nkEPGFitMx2ki2g=",
    "pom": "sha256-Ht4kLiN+Fq3bcJygUfrOrev7bhPsxvM4lebjS7aVeRI="
   },
-  "androidx/compose/animation#animation-core/1.7.1": {
-   "module": "sha256-q88ZMYUzCtX8krL4M6pGQl6PXcd1heV2a52nFJvMdys=",
-   "pom": "sha256-g/pG4pAzTxK1sZEEJ4TEe9WAAG7yxhHSD8vt5Ng4l6g="
+  "androidx/compose/animation#animation-core/1.8.0-alpha03": {
+   "module": "sha256-r4SueHcEQ+JX9scYoEh9mIwe8YBYl7X2x+v2M1MAdUw=",
+   "pom": "sha256-UA0Hrtp1lEpuQudvrzlRn2quLWeW0/IfbCrYGhPDhW0="
   },
   "androidx/compose/animation#animation/1.5.1": {
    "module": "sha256-xilK6R0drw5wV/oKZ3TczsuU8d9B7V0JzqCYXgSOlUw=",
    "pom": "sha256-IvTPAxFd2wUzSXrRf6doqmIu6nfhcN4lLm/KdlvX46I="
   },
-  "androidx/compose/animation#animation/1.7.1": {
-   "module": "sha256-C7mqDLD2HDSyJH/0bYowE0FdGQf4wzrSJarkeLKRQsE=",
-   "pom": "sha256-0tdRye8X7WoNmtw7LAAVWUGE1Lp6wBFm+EDFWiJPBiI="
+  "androidx/compose/animation#animation/1.8.0-alpha03": {
+   "module": "sha256-VYZNjTa5Kr3jUa092kQz9VFvsPVV8yviLRR+NgwEIAs=",
+   "pom": "sha256-ACDvsEWaJnqWK6uRSTkl73P7FtJ29TOFFsNyDPUXwqc="
   },
-  "androidx/compose/foundation#foundation-android/1.7.1": {
-   "module": "sha256-MWLWkqjoCLmQWmdtRXkSjpn0zzdAe1LtwgBV7oIfrvI=",
-   "pom": "sha256-aLV913UKLX/UDnD1314ahLBQ25lYK1yzVB7IuT/5a8A="
+  "androidx/compose/foundation#foundation-android/1.8.0-alpha03": {
+   "module": "sha256-Y/unKuln30RRpFGG5CLSXn18/ILTsCkH5+xedK+qSpM=",
+   "pom": "sha256-v6vocvcoIQD2MawMLID77TlvZ2qHe45fHZ6WPoZIYpU="
   },
-  "androidx/compose/foundation#foundation-layout-android/1.7.1": {
-   "module": "sha256-gnA5HKUWLrcerh0Rhb++uH9+n/Oxugl405xCzFXhssc=",
-   "pom": "sha256-O8ipK4HdsJNzKzamTeHISQbl2+bibYy1E7b4BPlJFyc="
+  "androidx/compose/foundation#foundation-layout-android/1.8.0-alpha03": {
+   "module": "sha256-vDIFeUhHXHfeq3ZB20GbXgCngLfWHdFaq3vDKkqe7oU=",
+   "pom": "sha256-C+N+5R3dqxmtXfXbqF80U6njXcso+yAT0qNjpXBTYK0="
   },
   "androidx/compose/foundation#foundation-layout/1.5.1": {
    "module": "sha256-nvvderuL3xYlJmpCpWAWgDLRwN9wRsNbIFwmaKVyccc=",
    "pom": "sha256-70oFvO6JAfgCW+CSHIVzyh4HBJsoqWpPxzPM8IsCOSw="
   },
-  "androidx/compose/foundation#foundation-layout/1.7.1": {
-   "module": "sha256-NwA38s5F0jaPgKdRP3bYP2wNznMmV6Dybctw7g/OnRs=",
-   "pom": "sha256-/k+mS+AVVi02mn0PgjxLk7s5enr5ifkSEf9vnl73oj0="
+  "androidx/compose/foundation#foundation-layout/1.8.0-alpha03": {
+   "module": "sha256-0zDZp1iJuG97JtP+j0JimQ0oKPko8tTb8wQ/Y/vpoi8=",
+   "pom": "sha256-xGnNzSsF45sAvsqvNhxxmvHMN/kVEdulggPp/9yzt/A="
   },
-  "androidx/compose/foundation#foundation/1.7.1": {
-   "module": "sha256-8UGCh+D/YBJtozS3MjT5FmxpnM+pCvq4AEMCK0SmYC8=",
-   "pom": "sha256-fvQJ51p+K1E4IpnYY///oBxH7DIBzrOwDdcxLRQRgq4="
+  "androidx/compose/foundation#foundation/1.8.0-alpha03": {
+   "module": "sha256-zjQd9Feu6IuYYmajfN5FZuLkw47rLi3SD5lcSZGfmxg=",
+   "pom": "sha256-IVD+4u0aeLFHjPuUCsuMbx8ywNqfKyy1vgc0fbuvpN4="
   },
-  "androidx/compose/material#material-android/1.7.1": {
-   "module": "sha256-BA+uBe1yu/1ENsq/H8cDscrp3T4cnP8DtZCiYh8AQHo=",
-   "pom": "sha256-adx8goMpFqeIBxYO4ULhu7sMYvjsrtQvZsqqGagWeAs="
+  "androidx/compose/material#material-android/1.8.0-alpha03": {
+   "module": "sha256-WIq5iy4QMuaI+TNDToejXXxdRTHrMyL0Df+wMKO4bVE=",
+   "pom": "sha256-77tBL/YP6ZVRgHNuoCR2FTTMjNOqjoeJWLjOgLXml0Q="
   },
   "androidx/compose/material#material-icons-core-android/1.7.1": {
    "module": "sha256-Sv81BOtCupbOJ7Jyk7klCHxMvt7UnHUTV32cSXe1FlY=",
@@ -190,29 +199,29 @@
    "module": "sha256-+Aro8v2w2WMZmg2LzewwiELRoWVHeksvSBbrhPBm+dA=",
    "pom": "sha256-wt5sb3ds75gKbfsFPhvKx9m3bARNROHhNlSRHGP/NgA="
   },
-  "androidx/compose/material#material-ripple-android/1.7.1": {
-   "module": "sha256-JdRKSRiL9zmnZIjkNbm/ghJzgip2juqwqKHAYuC3sN4=",
-   "pom": "sha256-taLTn8PCjYypQsuIRkcLAVs6pU0pJgtPmSHrjeg44/k="
+  "androidx/compose/material#material-ripple-android/1.8.0-alpha03": {
+   "module": "sha256-Dscm24u+fIJhzo9ZlBuo5NEcRRhfGci3pNizNw7OKqQ=",
+   "pom": "sha256-hAfbhj+gaR5Q9nStxmwJuhAhumzLhPoklTpl7MBduIg="
   },
-  "androidx/compose/material#material-ripple/1.7.1": {
-   "module": "sha256-tZ35DBn5fhVmHkh+M2u73hXzVMBKa2fKKOS8IZfz6C4=",
-   "pom": "sha256-H7d2DyAzAuLtzpfiNNr20WIBRWXF0PJEIeXj6907viM="
+  "androidx/compose/material#material-ripple/1.8.0-alpha03": {
+   "module": "sha256-PTDxSpyoYmX0I3hUzkkEPzotZbJ/QnQ7DUL1jPnKFXw=",
+   "pom": "sha256-BjNSZh5lG1XCZIcLgUUlg0ZeFuwcJ95+YfoTs+PYpCo="
   },
-  "androidx/compose/material#material/1.7.1": {
-   "module": "sha256-qI9SA2Zs6xBr14mn7coH6CUD46tGTIvX20Bj3moffEU=",
-   "pom": "sha256-KI+svkVEwwBvPUPXA57T4U4QnDk6Jq2+BDbor1W6zlQ="
+  "androidx/compose/material#material/1.8.0-alpha03": {
+   "module": "sha256-p/hhauAQ8/oE1iaD1yEnu4fjXp9gsVv4IuhHW6FPj9g=",
+   "pom": "sha256-SBMSi8FrUjTAs350zd34yLoPY4u3N6lSOMajokbDvJ0="
   },
-  "androidx/compose/material3#material3-android/1.3.0": {
-   "module": "sha256-3JTTCxA+l3BqHbPJCViv7/bzSuPC2IhYpqCnnE3tq2A=",
-   "pom": "sha256-7Kzh+06cXjahVNDlztUPDcd42Gh2jlRzaCJIO0E6lEE="
+  "androidx/compose/material3#material3-android/1.4.0-alpha01": {
+   "module": "sha256-M9j5B+N+Bxaizqb4cyGb4aekSJV1lQs63JfSLT30+f8=",
+   "pom": "sha256-FYnEnL2u4xoLUha8RNPYtEWGjzp3dYxyq9dhgRcu02M="
   },
-  "androidx/compose/material3#material3/1.3.0": {
-   "module": "sha256-jGzdL4RJeTOpHm39Ru9MGME7EaCR43wu43zEdaVznnE=",
-   "pom": "sha256-GPxvILDMRWlU33ZkD3lkLW1weGgL6dEZMNhWFoyQcPA="
+  "androidx/compose/material3#material3/1.4.0-alpha01": {
+   "module": "sha256-igOiiUr44dhBOUFQCxVi8KyvBLu8U+R4uvw9DRt5PG8=",
+   "pom": "sha256-bIUkbPX81pk6X78NQPcAS/3s0EwecXQ4203ouW/iZs8="
   },
-  "androidx/compose/runtime#runtime-android/1.7.1": {
-   "module": "sha256-J8tPXBBP28Ojcdr3O/IpclobppGmmlcms+bhriaFdHs=",
-   "pom": "sha256-3I2H2cXlYSsc8kT1Esl8TsSlDh/pg309UR+cHW2sIkw="
+  "androidx/compose/runtime#runtime-android/1.8.0-alpha03": {
+   "module": "sha256-Y1Ci9HzyL3BEqvw4S1bJuQaLm6YMW/CkZRa4BWN1pZM=",
+   "pom": "sha256-+Ch8CgbGDDJo0Sn+t0MYOFTY+mhaJw3gnEv5WTI9oD0="
   },
   "androidx/compose/runtime#runtime-jvmstubs/1.7.1": {
    "jar": "sha256-Hwg0fdVRX6enZNbJchpD450k2kbSe6VUupROVzzwVBI=",
@@ -223,9 +232,9 @@
    "module": "sha256-FzvjOTjImZmWKc06tJUC+9joB0VDgSl73A2lC7I6/Ck=",
    "pom": "sha256-QglXJx1ftRMDuRyRlY0jlCdiVKU9dvnyWW6yEqaGi+Q="
   },
-  "androidx/compose/runtime#runtime-saveable-android/1.7.1": {
-   "module": "sha256-H7QcKc/AvJNhD8ab2X4M3z1FfDL69n6D2O+PHUAKDYU=",
-   "pom": "sha256-RXJwaA3jb1My5h08doVeb2NvRS2dZubu4bzs59VpMyE="
+  "androidx/compose/runtime#runtime-saveable-android/1.8.0-alpha03": {
+   "module": "sha256-rhny8nws+pqNpqt4JGR8qULIVGf+Gb8qHrXSZBXN64w=",
+   "pom": "sha256-5QirXIA9crZYffINwTJOscP8/YeBCbYBvD+ZdEkr440="
   },
   "androidx/compose/runtime#runtime-saveable/1.0.1": {
    "module": "sha256-wNbxQlQtjXT2VIHvZSbSviZfAfgSoRKUj83oekWPT7Y=",
@@ -239,6 +248,10 @@
    "module": "sha256-Oflyur/Hr6pqaiVKqqoMOh8NuG3tFtMuI2CYifXnyQQ=",
    "pom": "sha256-VaB8OTTVFOaIK4UBYwUnXf/1+8Bs1uG4JNK2pY0VuFI="
   },
+  "androidx/compose/runtime#runtime-saveable/1.8.0-alpha03": {
+   "module": "sha256-gqSBbLtVPuHmUFwYoDLAy76LllGMJbyKBtLmm0Exnug=",
+   "pom": "sha256-YBz9nw5manFdfuNBeGmLz1DVNTs/HVmpZxUzM7iKg+k="
+  },
   "androidx/compose/runtime#runtime/1.0.1": {
    "module": "sha256-JUOox+3Ba96R8UAoa0/Tdz1yBKKDpOyZ9uXihqqSwMM=",
    "pom": "sha256-iriBQ6tzG09pstEhQ6SPMskYCQSz9ZJVyVAFNndOtMg="
@@ -248,13 +261,17 @@
    "module": "sha256-vm5K+8Xjvo8ktfHWAsu9OvRt4mKT1ievVsQg+kQN0KM=",
    "pom": "sha256-AZRQeUquDM7bwmE95QF6n0Q/h2IjogGsSvDcU44bD58="
   },
-  "androidx/compose/ui#ui-android/1.7.1": {
-   "module": "sha256-LJ4qM/HoJmKDj8ktFRluI4XtnO4hsM1oXmrv/+lp6J4=",
-   "pom": "sha256-DRLdm2H5bkyR0ogOlpYtHjc802WiOSX9y+Jkquiltvg="
+  "androidx/compose/runtime#runtime/1.8.0-alpha03": {
+   "module": "sha256-9fCOAcOVnvsyYQxjaeT7x8YvrprLDSXbXGpF+bdAYX8=",
+   "pom": "sha256-9vLNbJ+zKFEX2L/Ln8TvUEn697Q1iGhc/A47xLiNYyc="
   },
-  "androidx/compose/ui#ui-geometry-android/1.7.1": {
-   "module": "sha256-Q8vYx5hzbBbgXjm22PPZkBi4vPbQ079XRfGkRe0136g=",
-   "pom": "sha256-P3Jvk2yX4iZZEo2wyjS/o2MaZfZXNox1Z8BFef8gaD0="
+  "androidx/compose/ui#ui-android/1.8.0-alpha03": {
+   "module": "sha256-7PHfjVvd+2+DMglBNNjkbV9O63vB3J9BIKZLbKWH0/A=",
+   "pom": "sha256-akkbFQQdjBPLDUeKwXxyo6zZ0TYGkA2boWxF6E29+JI="
+  },
+  "androidx/compose/ui#ui-geometry-android/1.8.0-alpha03": {
+   "module": "sha256-RmDAb7TMHHRmHHbhBtDcbCIx/PZj3DK5Th0PJW8TNQs=",
+   "pom": "sha256-/lksisVRKs6kiANmfBmcSKpol5EIZ1Sc5tFp9IDBej8="
   },
   "androidx/compose/ui#ui-geometry/1.0.1": {
    "module": "sha256-4v6ktWj/k+NAvEsYyKPCqbr98+EhDZ7TADbB2YiL42k=",
@@ -264,13 +281,13 @@
    "module": "sha256-+3i+EqbPz9OkBQTlj8PBO3V9XXPF3/lphgPWzcX/t78=",
    "pom": "sha256-5FeEQcKfvr58/FynvryjitVvdfN+75cXGNptW0Tq6gM="
   },
-  "androidx/compose/ui#ui-geometry/1.7.1": {
-   "module": "sha256-cxTyuSwSO31N186JEOR36KLOW1rmxQOHoX1vcOy2HVw=",
-   "pom": "sha256-5g7wkG9eMK6y94tAiHZtB9J3JueSYjggs1Ttvn4jsE8="
+  "androidx/compose/ui#ui-geometry/1.8.0-alpha03": {
+   "module": "sha256-YqSplXc/C1E5xBMZgyO6kZ7RX0nbKb1Gm0jhHR45eeA=",
+   "pom": "sha256-8b5pGNKsq7w52rw3LpUNqpztH6GAfgP/b4mtK+XZ2Do="
   },
-  "androidx/compose/ui#ui-graphics-android/1.7.1": {
-   "module": "sha256-0zWsXTaLiuGQhlbeMJ6DxLyqJ30mvjITeQjXuFmM8qs=",
-   "pom": "sha256-fJhlxOEE0M5fuTR9lN3le6w6u8fcAOkZY5BE2phL7Xg="
+  "androidx/compose/ui#ui-graphics-android/1.8.0-alpha03": {
+   "module": "sha256-KOtIfexuyBekGJ/faBj3WrGWAG10MfaK+THhy7K8YHw=",
+   "pom": "sha256-ztPTN+Hxeqwhx6aweruEVVApVNoWlxBgwd9AEUr6FhI="
   },
   "androidx/compose/ui#ui-graphics/1.0.1": {
    "module": "sha256-rZzkDe7HIbiYjEOrhH2APQC+6Ixnz8g43uVlaR8125U=",
@@ -280,13 +297,13 @@
    "module": "sha256-W5eZynQptpDtmg4QQXgCI7nPrpH+YY2JbRwmZaJ42hI=",
    "pom": "sha256-1Cg/EJklMwBQT23rzwwl9NB+vhvX2eBuY8HwW0QSgKc="
   },
-  "androidx/compose/ui#ui-graphics/1.7.1": {
-   "module": "sha256-qxvKDzDHDwr4OQ1QR6dgTyN/QqWkjKqshoS8SB5Jy1U=",
-   "pom": "sha256-NDgqLt0jgeyQlJaRPeDhctjeH2i5lB9axI8r1vufwdU="
+  "androidx/compose/ui#ui-graphics/1.8.0-alpha03": {
+   "module": "sha256-t6ZWxNvfbGhIb5KN9T1B95IAUzodc5Zr2csfWVD7soQ=",
+   "pom": "sha256-g9Xqhn1sPFBg60vthm2l+t42yxb7deAc0nYfAKxM2W0="
   },
-  "androidx/compose/ui#ui-text-android/1.7.1": {
-   "module": "sha256-Tvghwe681Uve/nvGXUlrEmbRyTC1ZC1/fwz0MyVylcc=",
-   "pom": "sha256-cIMLog1Ofm1zJ2QiWQfn8Jm6f1tXnbTbW0h0mVhv6bU="
+  "androidx/compose/ui#ui-text-android/1.8.0-alpha03": {
+   "module": "sha256-wi+Pn/NBv/JQ45VJbV2aRKJ/SOfr4WEh4l2yydj9s3o=",
+   "pom": "sha256-RXCXZ1HXZBzpNZ5MvrEVcT0AXDQoIhWTtdlUPghOKNo="
   },
   "androidx/compose/ui#ui-text/1.0.1": {
    "module": "sha256-Q6HslNPOzF870g8cU1UasDoLpyivGHGnS/I5xBh5Xxs=",
@@ -296,13 +313,13 @@
    "module": "sha256-uL/urrR9YUxlsTGmFQS6cF/05x6p3JxIXbbWJt8Zri0=",
    "pom": "sha256-nvdG0Zibq+foYkMcozdrVZuAhakXF/jVd25AAaZe+iE="
   },
-  "androidx/compose/ui#ui-text/1.7.1": {
-   "module": "sha256-T/X4P/2+2XfVUwxXdF3lYuCJDSX34v+XUWAnQOUJhtg=",
-   "pom": "sha256-st1RJs1VB2OS8+LxNd5u03ALdrsUBIyx0sTMPfyFIho="
+  "androidx/compose/ui#ui-text/1.8.0-alpha03": {
+   "module": "sha256-CLpcP7rIAMAEqOoUpzVRr0jwu6K+lMt2lBJMzxe3FEs=",
+   "pom": "sha256-XpUD34YMzNhSrhLJgTR3Jpn/zOjrvywpn3OpcfNF1qI="
   },
-  "androidx/compose/ui#ui-unit-android/1.7.1": {
-   "module": "sha256-t2eXoKEeob+YoGmQjpIeam3JH2/0DnPKrMlA/5hj/jQ=",
-   "pom": "sha256-OzKhfYNh0qiuEb3gltTph1Vw1rOSAKa3lYEqtaqimck="
+  "androidx/compose/ui#ui-unit-android/1.8.0-alpha03": {
+   "module": "sha256-xMdeu2+EKHcJSbIKqcIgqBXhdlhENeTgk0T3asWpAg8=",
+   "pom": "sha256-Y7thrinydEBOVeTSb7GUnMcgbI4bh/fZWyqe1bgjFFM="
   },
   "androidx/compose/ui#ui-unit/1.0.1": {
    "module": "sha256-PbEuW0fW9tqR7Ub+uQL+URKCyEbk7xr/u5FHefprEII=",
@@ -312,17 +329,17 @@
    "module": "sha256-BMpIt6dZRpZTXMJeGo8cMteWb80yKTJslKT5D9bVR44=",
    "pom": "sha256-nj6Heqx87vEkWZGzQv6KBsfXsoiblEVo8r4jAXTcWOM="
   },
-  "androidx/compose/ui#ui-unit/1.7.1": {
-   "module": "sha256-BW2FMIq5GNgyW2V+/wAjQ9cj4XC5L7euJ4RFiIAVmtY=",
-   "pom": "sha256-6OQytUWH4sXwdd1VJxTknSotbVe6DjkPmwKswMqn/7w="
+  "androidx/compose/ui#ui-unit/1.8.0-alpha03": {
+   "module": "sha256-3o+7hLPicpQdHRpM6CqWocFzsLfFaes7X6eOvh1mvz8=",
+   "pom": "sha256-lmjkb9m0EZB5K2XGarM0YUVmTN3rPLlIfX8dBkEjGlw="
   },
-  "androidx/compose/ui#ui-util-android/1.7.1": {
-   "module": "sha256-966LX6gQU0RSrgzjUzsRDxZFD/u1yzi8kMVnSAZ4wjM=",
-   "pom": "sha256-iGooXaIDbfOeGO/2S9Ld1P+ylP0hVD1Ef9Yp6ZuyZJE="
+  "androidx/compose/ui#ui-util-android/1.8.0-alpha03": {
+   "module": "sha256-rKr9W1yOzJcS545ePEgThSWzYi1jU89ofnUqye4X33c=",
+   "pom": "sha256-4n2K2M93uXEGMQiITz1V/SC32qthBKkFtrM/6CFJrHw="
   },
-  "androidx/compose/ui#ui-util/1.7.1": {
-   "module": "sha256-xsFb91JAVlyhhqyCg7Ai8s3qYWrSjWYzyMQh91w7klc=",
-   "pom": "sha256-yeVy8OylFHdTxX3bW7+NZ+Jqz/pWG4TpFLOu/hQla+8="
+  "androidx/compose/ui#ui-util/1.8.0-alpha03": {
+   "module": "sha256-2yunMaNKP4HsPdW3HxydPsoG+T9lsvIkwQOT3TtFRpk=",
+   "pom": "sha256-s6TdrUVdcjYPnRQiHYgMb8poteNAH8iPtS/qxamCq2A="
   },
   "androidx/compose/ui#ui/1.0.1": {
    "module": "sha256-VwMaasm2DltWeS6/XN5uFoEv9WbtkZDL0YiwC0bBN3k=",
@@ -332,9 +349,9 @@
    "module": "sha256-UHQwhe8wRLiCQnbAlIWaLHAt1TJiVA9CJilQoQCwZnA=",
    "pom": "sha256-GkpGO3kFc5w7d/M8GOi7mZ4++l/cbDdKN/xpWlojWyY="
   },
-  "androidx/compose/ui#ui/1.7.1": {
-   "module": "sha256-QY/4FsVpB7y68UbORsqF3Pa35xUXfraCz/D7nvYn0Sc=",
-   "pom": "sha256-uKdCAOIt2ueyyZ0dqSklLqIcgrzEuMKKQztgyEMjQ8I="
+  "androidx/compose/ui#ui/1.8.0-alpha03": {
+   "module": "sha256-S8Gp1o/YgkQBrPFoUJG+MPJdEVDyHCFE+Vdpkbdsrt4=",
+   "pom": "sha256-JgGHCal7M+bWlJFM0Ot6hdQvuVYMLs2wMOSnTLMWxuM="
   },
   "androidx/core#core-google-shortcuts/1.1.0": {
    "module": "sha256-UOPdyUI2kQ5hRYijrCmm/XZbg526DMWDmkmNMYKX+I8=",
@@ -366,13 +383,13 @@
   "androidx/customview#customview/1.0.0": {
    "pom": "sha256-zp5HuHGE9b1eE56b7NWyZHbULXjDG/L97cN6y0G5rUk="
   },
-  "androidx/databinding#databinding-common/8.7.2": {
+  "androidx/databinding#databinding-common/8.7.3": {
    "jar": "sha256-Zsq4JjnawPbCQzRkwJOwdNYIxLuIfsOKm4vErJgSZzI=",
-   "pom": "sha256-AQGf9/Vhv2TVaegUbZt6csYkLy/b6toB+MgtUub0Js8="
+   "pom": "sha256-n+PDSKMnWP7DyJbrWleh9jyiuJXePYZ1E7Zx4e4iDqQ="
   },
-  "androidx/databinding#databinding-compiler-common/8.7.2": {
-   "jar": "sha256-+BvLBHX5CY1U7RFBRSJY5Lk/4aihK14v97k7rKjicRQ=",
-   "pom": "sha256-2C3qfNGkIhr4HbOCWiEZBFM7SXrevHzN2GH6AESp/Y0="
+  "androidx/databinding#databinding-compiler-common/8.7.3": {
+   "jar": "sha256-skMcu+ONCjHgAbfDT1L2mjI/yexXO2r+WJPaztWrMoU=",
+   "pom": "sha256-HHunhKp5zc9OfMtUmGdZgEpo+oz4v/sy0FOP6gwd1Rc="
   },
   "androidx/datastore#datastore-android/1.1.1": {
    "module": "sha256-cj7ozPSDglESIdoh4KPv3Nz1ix3kiU/drEBaFIERnCU=",
@@ -416,6 +433,19 @@
    "module": "sha256-bXthnLEipKiiCSCHHbaohvOIQ/adLqqVISccLAi2NqA=",
    "pom": "sha256-p7ITPxYF5+mMFRg27BYoyPBki4FWt3Yx8vIZbiTNOzA="
   },
+  "androidx/graphics#graphics-shapes-android/1.0.1": {
+   "module": "sha256-mlUIyvAtePzycpOU6X57J6Q3hic+F8y2W/jhsApZgyQ=",
+   "pom": "sha256-gd57zIVJCE0QTVrzOxIPk+ENRUJKFaRUz6HyQwSqTRE="
+  },
+  "androidx/graphics#graphics-shapes-desktop/1.0.1": {
+   "jar": "sha256-8wXB4aw+t9IOVFUPSOB7VqlpUUc90/57uJE+0M06XpE=",
+   "module": "sha256-0lI9c6u+Lx54cQatTh96zuMKfGI3D4W7TXgnAPD9BwE=",
+   "pom": "sha256-8cK2TcpMcwYnX0QhdnEnQOsCG3ivD4oxbFd75j3rxuc="
+  },
+  "androidx/graphics#graphics-shapes/1.0.1": {
+   "module": "sha256-LX9tVQQimfnE+EeKoJS8QJmjRpAnef8wkf7R38K2L1M=",
+   "pom": "sha256-drUM5mT6RKSxZUIIHgiJkc8xaubnI6pM0BpicZ8aiic="
+  },
   "androidx/interpolator#interpolator/1.0.0": {
    "pom": "sha256-DdwHzDlpn0js2eyJS1gwwPCeIugpWSlO3zchciTIi3s="
   },
@@ -427,39 +457,75 @@
    "module": "sha256-5IekwAfWq/KdAQg8M+KGls1Cz/z3FEidyR6Xw9QsYGA=",
    "pom": "sha256-jwAH1nB0myxwwibXX+ODfGQ14bQANvHrgpB46QRhp+A="
   },
+  "androidx/lifecycle#lifecycle-common-jvm/2.9.0-alpha04": {
+   "module": "sha256-AmQtIX4TBCQGACvqH5bE2k7QRJBHX6d6zjkI7ehBnkM=",
+   "pom": "sha256-QVVy3XACLGomU4Kc2ZDc96SHwewSSc69wNQ5Skeue5s="
+  },
   "androidx/lifecycle#lifecycle-common/2.8.7": {
    "jar": "sha256-4mxtfQSkkMb9qhQVrJV5en3MdES+Pzqz2ayth9rkkhw=",
    "module": "sha256-DeePwG7lBF1o/H6BwxOio9U6x9En95+byVq/e+SeV2Q=",
    "pom": "sha256-9Vz/SvKIUl1CXEZ43bNrqGRZH18O2huSIFZ8NshRO0k="
   },
+  "androidx/lifecycle#lifecycle-common/2.9.0-alpha04": {
+   "module": "sha256-AkIg6aMNRLsoYXXwvs5OeMNpYycZdDta+eCSRpEen5A=",
+   "pom": "sha256-6ZVZy0XS8qzmiIKE7RKP6XcE5o4F2OAX30NVOqaV7uE="
+  },
   "androidx/lifecycle#lifecycle-livedata-core-ktx/2.8.7": {
    "module": "sha256-PRiLtiL8uwIdk8wAfTxHfU9AKub1i3/EakQdCrcGeK0=",
    "pom": "sha256-L+CUUbL5uqaNBcClSer9urSh5P69PvpHSraHXY5rJxw="
   },
+  "androidx/lifecycle#lifecycle-livedata-core-ktx/2.9.0-alpha04": {
+   "module": "sha256-48U7IzsxYQqsXd/i5mS7NzmXeRm2h7n02QY/J8fxHNk=",
+   "pom": "sha256-CyoJGZzRlxJ8rxwMu3v+wIJ/XDhmGM8/O4m1G7WYcuc="
+  },
   "androidx/lifecycle#lifecycle-livedata-core/2.8.7": {
    "module": "sha256-sKHafx/jYGDseEfxlyhXokt9sp5s1FFuYsVSAAnYE8I=",
    "pom": "sha256-5eML08Ctu0JGtP6vXTjgs+q25JWxJu6USX90kMo1FWo="
   },
+  "androidx/lifecycle#lifecycle-livedata-core/2.9.0-alpha04": {
+   "module": "sha256-dAmjXXrMFRYzURQukzP9tIVR1qATatzcgRFzpPInVpA=",
+   "pom": "sha256-tTQY33VMakxJE3UMGH/bsbEp7dCnN6XxMDSRt8s4nCM="
+  },
   "androidx/lifecycle#lifecycle-livedata-ktx/2.8.7": {
    "module": "sha256-QZCrI+E7vNbMP10HN7Rfg6QAQQR4Col8/YaX4CQhyJU=",
    "pom": "sha256-kgv4IXw/1fkO03KmqIenBXnDiaHt3qoHiC7389ywPcc="
   },
+  "androidx/lifecycle#lifecycle-livedata-ktx/2.9.0-alpha04": {
+   "module": "sha256-PEYJ1CrQkhpGwtu2Pofqw8l41lvt40sohU1NvbvGhX8=",
+   "pom": "sha256-IcrAlOSOQM0fAeXbfb7Si2nc7D8f3Y9SRha3YFx9f0g="
+  },
   "androidx/lifecycle#lifecycle-livedata/2.8.7": {
    "module": "sha256-1yUWz854vvZU/l30yZudq9GXgMlQUyaKbVtLDdotQyM=",
    "pom": "sha256-0yTLeFE01Bl1dwkRj4biqI88wLIivYwjSV3by3qADKw="
   },
+  "androidx/lifecycle#lifecycle-livedata/2.9.0-alpha04": {
+   "module": "sha256-IqGUkqlb0emZz/lpJ1E1wARyQk1yhbEyvyN0+1RZBTw=",
+   "pom": "sha256-jDGSeQoRzEUUE1/yikzqlD/VPqywRRRd6F3RFZqYo3o="
+  },
   "androidx/lifecycle#lifecycle-process/2.8.7": {
    "module": "sha256-mKHAjBDP1L2qienCVqm5bAnN1bz7sDqSYIF6bYnMI3g=",
    "pom": "sha256-gbo66f/iWUvyGjXhgctTzns5bzV/fDy/++j906IzAzk="
   },
+  "androidx/lifecycle#lifecycle-process/2.9.0-alpha04": {
+   "module": "sha256-9M19aKSexrC3kr91S750kvqdsue+VNd/+mKxQqgrVTY=",
+   "pom": "sha256-P3jk00NyyppaHojts+0USLwT4jIocJ2c84X+Epj2uXc="
+  },
   "androidx/lifecycle#lifecycle-runtime-android/2.8.7": {
    "module": "sha256-TRs4gcmNQpNMuNXefIqeEgSVSaUUdxhkfXvmym2VjEY=",
    "pom": "sha256-KMsZDeh94F08Gk92dNH0WLerk151z4O6KLFTm1+pPBo="
   },
+  "androidx/lifecycle#lifecycle-runtime-android/2.9.0-alpha04": {
+   "module": "sha256-z1FYgf8/o0031jpo7YynehSWLn5BJgmLfcD29GLd6As=",
+   "pom": "sha256-9VWOI7iuaPqle+sBQD4Nz0qHAw2bAoxSZpa+V9euGhs="
+  },
   "androidx/lifecycle#lifecycle-runtime-compose-android/2.8.7": {
    "module": "sha256-wCShZpTItcQeyO8O3iNl62Evij2iUBf98v80MCnzOQI=",
    "pom": "sha256-DMi8bSk7qjYAj3HfaNrMZWx2D/6y8CsxNKY23LlHBeU="
   },
+  "androidx/lifecycle#lifecycle-runtime-compose-android/2.9.0-alpha04": {
+   "module": "sha256-SbrokjKmYcgwynw2Miiw52/ABxaRMXJGKSYHy6f4FAY=",
+   "pom": "sha256-SvM/lffx//Kannr9fuObs8+bU3VT6kNLSekgUKMTcbs="
+  },
   "androidx/lifecycle#lifecycle-runtime-compose-jvmstubs/2.8.7": {
    "jar": "sha256-+P5MfIt9nJzBfmA5L2T2FZD4WJU/WSNzqwyN3VrRGmg=",
    "module": "sha256-5u7rnaQ7LvUAAI6coqmTMwDFfR0KoFyPO9MRMajSo1s=",
@@ -470,6 +536,10 @@
    "module": "sha256-zJiohJ2B2rMGS8n/hx5D6RtI4Lp9Uh98mbomr+wlZXw=",
    "pom": "sha256-zskvxmBNjuu5WJpsEdS75jYigPY62/hqns3GzD0UO6s="
   },
+  "androidx/lifecycle#lifecycle-runtime-compose/2.9.0-alpha04": {
+   "module": "sha256-UJOPAnvvFd++rrjF9eeWIBMpodiIIoJhwe1qyEoP9/g=",
+   "pom": "sha256-BQYeH2bI6SqUg92AKVi1igwM9ooyT+O49Xm2oI0yYns="
+  },
   "androidx/lifecycle#lifecycle-runtime-desktop/2.8.7": {
    "jar": "sha256-EL/lO7J1L5Z3UaUQLNt4Xu6lTh1N9r3oj7D1CwpJFWw=",
    "module": "sha256-1Av71SuALGpa8GMW9goihG5ljRLXw/xe+lqorJ1LAvo=",
@@ -479,27 +549,51 @@
    "module": "sha256-rcYVIeiU8WO+7jrtyMTA37WZFmO4jqHqd5j6yVaU4X0=",
    "pom": "sha256-Htpm9jgGDNOY5EiW+TTCc/ADuejtNplc/fPrEx8HI2U="
   },
+  "androidx/lifecycle#lifecycle-runtime-ktx-android/2.9.0-alpha04": {
+   "module": "sha256-D2mjiaYhJw0xTZufXGsY5wv7cf15FMydHy+9c2J9Rd0=",
+   "pom": "sha256-H1MhbtPzee2oghjN2rKSbFQh1ddHeB91LTN7JZXwNaY="
+  },
   "androidx/lifecycle#lifecycle-runtime-ktx/2.8.7": {
    "module": "sha256-Ccbc8P7irWnFI9tsKjQxaKjZ6dJ3Q8+Etpx1e3/KskM=",
    "pom": "sha256-sONluppAXk2pi58FCLmRzXb01aaCKQhHJMUFDied/BI="
   },
+  "androidx/lifecycle#lifecycle-runtime-ktx/2.9.0-alpha04": {
+   "module": "sha256-5IxXHfgtIalu9KU12H/MMNZOOBp3i01GQ+RWmF02D5w=",
+   "pom": "sha256-y31SPDcgqwxruGwzS65SZ0JpEOIl9+totzzWWgm5+Mo="
+  },
   "androidx/lifecycle#lifecycle-runtime/2.8.7": {
    "jar": "sha256-TueEUw5VB1QjA5XU9PVoF8n8vAjbTWRed0QfPdgsVrU=",
    "module": "sha256-ywDly5KDt1lI3MDScjT7bXKoDDTct7O41JMYXkMWv4U=",
    "pom": "sha256-YeEGnpk4pBTWv4OmwIjIpDaKJ6sjjmLvuN5E6dbqMfo="
   },
+  "androidx/lifecycle#lifecycle-runtime/2.9.0-alpha04": {
+   "module": "sha256-alImS/180kp21B2SLaGHOLZ6VpZqhgTjQlcJ5Vt3TwI=",
+   "pom": "sha256-K4nAaXQO2Y9bEpH7wYcvXVgLhBgRxESgDWGvRaDlW+E="
+  },
   "androidx/lifecycle#lifecycle-viewmodel-android/2.8.7": {
    "module": "sha256-sEmUzmfWmZQ4MW/0Gy3bhGE6ZLj4E5nvMHSJWtgQZdw=",
    "pom": "sha256-s3waQR7rmHfw8leD0eyuz1ZWuEQsVEU4gEbmmqznxrA="
   },
+  "androidx/lifecycle#lifecycle-viewmodel-android/2.9.0-alpha04": {
+   "module": "sha256-+pybRltM1+MAB1fbSha6M2FwGePvTRDsOFgL3tlghdw=",
+   "pom": "sha256-2kDf31KeSI9vLQDX0ZP7rfUph6OPhb3fzSBKXCg80gg="
+  },
   "androidx/lifecycle#lifecycle-viewmodel-compose-android/2.8.7": {
    "module": "sha256-AysPqJLMBM7TnExfDHPloBSNoIR79L+3b8J14UPUjog=",
    "pom": "sha256-TZIH05CtwnAzrm/o5nQefQ+DH4EQaIHf51o1y47mmAQ="
   },
+  "androidx/lifecycle#lifecycle-viewmodel-compose-android/2.9.0-alpha04": {
+   "module": "sha256-nFCcchPO3Q+Cb7AY33cR5KCzdLGiRL2ZYnFIPYD4M8o=",
+   "pom": "sha256-8jPVOefgP3oKclFen2Bxm1ddN2+44dllpqFPXSlCvk0="
+  },
   "androidx/lifecycle#lifecycle-viewmodel-compose/2.8.7": {
    "module": "sha256-BRqR7t2IwYtSLEt7VA+TYQhe9EbyIjyhZYnZjtYmrHg=",
    "pom": "sha256-7hQf0QJPhZOnqeLt7Ba8E50vj1X+/e4xSyVvBWLlq1w="
   },
+  "androidx/lifecycle#lifecycle-viewmodel-compose/2.9.0-alpha04": {
+   "module": "sha256-IzL/4slhPnJbdY+4zKmnj/isB7I6MmRIHik7jjcXLic=",
+   "pom": "sha256-CvsQjZEfg2xgtaN1zOeUR8E87z/cVMrSzze9xwxVPnE="
+  },
   "androidx/lifecycle#lifecycle-viewmodel-desktop/2.8.7": {
    "jar": "sha256-IewOd9wC7Q1r/m88un9D4lQARG2J3thWjuFlQ34MGSI=",
    "module": "sha256-WA2ZXD2wdDeY8sFz5jzxnIDUpxmZwgOaR2a2x8cQbWQ=",
@@ -509,10 +603,22 @@
    "module": "sha256-qZ49Ahjukr2o9cHr8l1IMrMB71gQYE4uluS2B+v2p/U=",
    "pom": "sha256-kzgneQTN8EjY8dNZ+uVTejUMZPDeFrcf+k4gpCPIp8I="
   },
+  "androidx/lifecycle#lifecycle-viewmodel-ktx/2.9.0-alpha04": {
+   "module": "sha256-m+3KtrPpNhuwowNvYuNmKMpQ5QkmYG/sk9/PVAl4nd0=",
+   "pom": "sha256-SfWG2tf9yD0F8IlI/4u+F79LfS/zDxBlBUAab4wU1yg="
+  },
+  "androidx/lifecycle#lifecycle-viewmodel-savedstate-android/2.9.0-alpha04": {
+   "module": "sha256-1Dfg+pQrb4EW3xbZsxAXcS73fmrA+uQ3WtZx7Ix6ESM=",
+   "pom": "sha256-F406nEIYx9tOURT9EurHJ9MsWjyk4Kej0uGo6P89Wg4="
+  },
   "androidx/lifecycle#lifecycle-viewmodel-savedstate/2.8.7": {
    "module": "sha256-urIsBn8lV3pqwzToaCQUgYBz6fRFA40ZA5yQ+HFvv20=",
    "pom": "sha256-m5HFWPwxzZpBgaQQ3bk2g1nLAjYqUK9koaMKEsPVwak="
   },
+  "androidx/lifecycle#lifecycle-viewmodel-savedstate/2.9.0-alpha04": {
+   "module": "sha256-4QuG0qoi0EcBf5CA3fG4eZ8kTUU2P1i2p50K0S0PaSE=",
+   "pom": "sha256-5OLxuZ6VmcyKvoa9tch7xHzY5lful7PPSCagZMA/m1A="
+  },
   "androidx/lifecycle#lifecycle-viewmodel/2.6.1": {
    "module": "sha256-K0BvrqXBLyuN9LemCTH4RmSPLh9NeDYeGY0RhPGaR5c=",
    "pom": "sha256-3C6OZdtT0hZZon7ZO5Zt7jNsHC6OhyhhZ3OJqZuLkTQ="
@@ -521,6 +627,10 @@
    "module": "sha256-8dgh/BgDbdIMwh/74C9UcSC/AFHgaunhl3FAITyTQ3I=",
    "pom": "sha256-7h37GDtTqmIzrVLtp6dU9y2Vptttyi85FEoWDetBlfs="
   },
+  "androidx/lifecycle#lifecycle-viewmodel/2.9.0-alpha04": {
+   "module": "sha256-+SMz7aeExU3BFyGN+iAw0s1+h1ThVzfRFR/4rl2qESA=",
+   "pom": "sha256-nxfl5lSJEA7bVPScQRnmZPMySdKLOOne790P2Snc1bM="
+  },
   "androidx/loader#loader/1.0.0": {
    "pom": "sha256-yXjVUICLR0NKpJpjFkEQpQtVsLzGFgqTouN9URDfjF4="
   },
@@ -574,14 +684,26 @@
    "module": "sha256-go5L6tG41C/xfEHnRUETPcYalZuWjzwqIiHCSz2sbDs=",
    "pom": "sha256-DkFQcz2QNGiUPxfdnOtOgosmMSlm4uE1R6Djqs0EKZ4="
   },
+  "androidx/savedstate#savedstate-android/1.3.0-alpha02": {
+   "module": "sha256-CExmuMwqdgiBDvJrB8/4MGw/oxFZlYFd/C1SQBwW+sY=",
+   "pom": "sha256-fSxtEEAwR2q6rtv2pRKJhkTBgzEvt4I6gIyt6qDmNJ0="
+  },
   "androidx/savedstate#savedstate-ktx/1.2.1": {
    "module": "sha256-lDWRhLK6UcD0mKK5BV03s3IjHvm8xUpJcqyZ8DA6//E=",
    "pom": "sha256-0JVTIR9nA7Ga79YI1gB8dxMtJ6KBVWqOaJ2Sdk7CfTs="
   },
+  "androidx/savedstate#savedstate-ktx/1.3.0-alpha02": {
+   "module": "sha256-SEH0sKRs191KHON8KgVszXk/Py9zOERMveXFNsy6ia8=",
+   "pom": "sha256-YXy9NYH3yQo6hsyCxNMHkTibPKtnHG0VbFtjTc9RbX0="
+  },
   "androidx/savedstate#savedstate/1.2.1": {
    "module": "sha256-W7ZW/HYNnjmWtTUWDLtBBgM8n3NukInm706wxml4UGY=",
    "pom": "sha256-DTO8KF3x4S8ieA8WJKbws46iphgbCVXsZkHK9iDFDL8="
   },
+  "androidx/savedstate#savedstate/1.3.0-alpha02": {
+   "module": "sha256-rWQhHOt7ABkgF/iwcDqRSBT1Z8Oa15OkpWAZ7QhOFHI=",
+   "pom": "sha256-o2kvHifjik2QZFyAXVt6YjubDmfqBdpzmfnhpZ4fV1E="
+  },
   "androidx/security#security-crypto-ktx/1.1.0-alpha06": {
    "module": "sha256-FrNIdjK2LrVrWaDh3W6OjpITi/TnBWHDhkvvAcE8Zk8=",
    "pom": "sha256-rxbU+p5jsHB3DYa0xDmISgohmPNuI2OkaxvCe9clx+k="
@@ -626,16 +748,16 @@
    "module": "sha256-RlwbR1AJLr8LAx4G7P2AEffhWs6NzLHkxH1An3e+y6A=",
    "pom": "sha256-GuzFFWca/IS1/1so1Yle+0Q93atJ3VzHQAl2oc/FEMk="
   },
-  "com/android#signflinger/8.7.2": {
+  "com/android#signflinger/8.7.3": {
    "jar": "sha256-wdyixoNjTuGilCmPnHF5V4r2qG4IC9xA+WGRW8XIFC8=",
-   "pom": "sha256-+Nlz5WpB7x6khOXP7m2aIFcyrTGov5xBpGjcH/oKsJU="
+   "pom": "sha256-/EbBXN+8shna1dluzsd0AikmzP+ZMmOEO+srUyup2h8="
   },
-  "com/android#zipflinger/8.7.2": {
+  "com/android#zipflinger/8.7.3": {
    "jar": "sha256-gd1IVhilCaMjWSm56xMJHYhEUmYd5s5aRcw4scVVQhw=",
-   "pom": "sha256-JQzkBbIaA5xl06CkTwNwz1mfjR/mQQkG0NmPT5m6z8k="
+   "pom": "sha256-eoR+FAkDQ1VYyEcDqQpS+1SGyLdn4MixrOkTVUsqW5g="
   },
-  "com/android/application#com.android.application.gradle.plugin/8.7.2": {
-   "pom": "sha256-s0CUyf2Jvehy8Lz6h9d+++HRb0tKnLz64dxI2eNVyDU="
+  "com/android/application#com.android.application.gradle.plugin/8.7.3": {
+   "pom": "sha256-lFjUZhcxlXbTf77C7HMwBh70tmbfhTijdbxTmGIpuRQ="
   },
   "com/android/billingclient#billing-ktx/7.1.1": {
    "pom": "sha256-PMPwTqj+PMOAi75eG0Y/3jQzM1RDOqeRERHQzK6Dt9g="
@@ -643,112 +765,112 @@
   "com/android/billingclient#billing/7.1.1": {
    "pom": "sha256-S+5D2uFUS1LoqOUCefEyBPcrve1/ECdDCbG4ekhLdgU="
   },
-  "com/android/databinding#baseLibrary/8.7.2": {
+  "com/android/databinding#baseLibrary/8.7.3": {
    "jar": "sha256-eUETcJ2rIbBsJis3lec8twj7rK5hcV80Nh4a9iN6GHA=",
-   "pom": "sha256-OcbTHhZrbU/09vCTLfB5kVZoDVfiX3E8WEAqMAmzsT8="
+   "pom": "sha256-3t+hkSFIJf8+NUON0wcZMMYfF/g3hz626xvpwqQ97J4="
   },
-  "com/android/library#com.android.library.gradle.plugin/8.7.2": {
-   "pom": "sha256-pvWBDNz+bwVIHtJf5olffEDwL2ZcD6Okz3C5XNhgAWg="
+  "com/android/library#com.android.library.gradle.plugin/8.7.3": {
+   "pom": "sha256-eo+bqKjZnZBI29ySvJZ9O/dcioHNgoIXceEyktO55fI="
   },
-  "com/android/test#com.android.test.gradle.plugin/8.7.2": {
-   "pom": "sha256-RpF0YddrSbf5q0Aw1iebH5GJeFcvO6KrhKZtzVl3ncA="
+  "com/android/test#com.android.test.gradle.plugin/8.7.3": {
+   "pom": "sha256-B/LW22Q19aXaVBwkIqVPtqlvfbUj5HL+fszlinvpPiY="
   },
-  "com/android/tools#annotations/31.7.2": {
+  "com/android/tools#annotations/31.7.3": {
    "jar": "sha256-slmV+nsiDTX7uOMl3wcfgpFpG/uv+XNMmOOPRewqc+4=",
-   "pom": "sha256-gPvd6AprCtEgkWukhxS0YppDEhBuASGe4dZxuykI2OU="
+   "pom": "sha256-IggjjUccCrksasegWaCp7INdWuE5Kq8Lsk5FW3D9a0s="
   },
-  "com/android/tools#common/31.7.2": {
-   "jar": "sha256-eE+AUG0Xe3cNUT9DAzFWCYk6mElH7Oocbn8JDLZvPKI=",
-   "pom": "sha256-gubnuIknJjmS1z6STcWF0aq33B+DrxitmEO7QL30S24="
+  "com/android/tools#common/31.7.3": {
+   "jar": "sha256-q7Wy8olUrAnc+10ZLjVa9BI2yDN6/AixaqGtwOiuv2M=",
+   "pom": "sha256-fWLfKNC8mKnW3l3Vz5pStYe59NOORrAiqY/KqXLgwMM="
   },
-  "com/android/tools#dvlib/31.7.2": {
+  "com/android/tools#dvlib/31.7.3": {
    "jar": "sha256-j9NJWi67ULGqyxtDYtxKRxuHRiwersQ2kbtW+JXpxjY=",
-   "pom": "sha256-dR+c4x3mn6slbazHyJbRJ3yuz47/OC+HFG/rivhh6kA="
+   "pom": "sha256-/u38iQ67+yMC/G83ZefB/V0/SBsTdC8nrbYArwRze7Y="
   },
-  "com/android/tools#repository/31.7.2": {
+  "com/android/tools#repository/31.7.3": {
    "jar": "sha256-FpwueneqMJeIedv4swQ2ZxFlhy/L392mxzWq3bZxA0A=",
-   "pom": "sha256-xMZLLfgLHCvbIs9HRUxYLiSZB5lw078mu1DfdoieA8w="
+   "pom": "sha256-/KvwRMRUxajJlJ6d7Flu9eqhvvBDsOEaLBlUspjH2wQ="
   },
-  "com/android/tools#sdk-common/31.7.2": {
+  "com/android/tools#sdk-common/31.7.3": {
    "jar": "sha256-T6RKfZZ13xPaYU3uUS35CtPkMI0K3bMurZn1fOWPZ18=",
-   "pom": "sha256-bsFDlhq1jIWutSaYTCgs1vXTwdXiL+fn1KY6FnWGYWs="
+   "pom": "sha256-qixXwckc96kRBeDOS73akUUdNka2fZHRVpVdvPTIwdM="
   },
-  "com/android/tools#sdklib/31.7.2": {
+  "com/android/tools#sdklib/31.7.3": {
    "jar": "sha256-Cj9wl6SgCzhARreDtwU6WewL2SJWq4S6pr2AeqAoWLM=",
-   "pom": "sha256-mCfT7BwVqKxPXthmHCQ6zK0UUlJ3LtrTF/daW3ibCpE="
+   "pom": "sha256-a/777V0ro1SwxNEVT6YIbnSBDSZdfOD5gdpRS4c1kS4="
   },
-  "com/android/tools/analytics-library#crash/31.7.2": {
+  "com/android/tools/analytics-library#crash/31.7.3": {
    "jar": "sha256-zKl6wpoTKb0xCj6DK25X9GIn5QGqUpwApj3yF8XX30E=",
-   "pom": "sha256-rBBC4sEx265SouZ2TDV4bxhBTgKqQWrGbQAlRgVzNEE="
+   "pom": "sha256-Y2k1CO6e1TLmb+4Skpna+6kaD41RZMGXS+IqWvLm34c="
   },
-  "com/android/tools/analytics-library#protos/31.7.2": {
+  "com/android/tools/analytics-library#protos/31.7.3": {
    "jar": "sha256-aSz5gTlf4XGi8in/cMxswd354iYbKOrdoiadZuVQl4Y=",
-   "pom": "sha256-cU7Ku1rvYje/tMFutI6tDSiW8q633v1nIuUYt5Nr9xY="
+   "pom": "sha256-OULGcsqFS4Ql6JllHPAj9imcYkgXxSCYA0pOXkImS7Q="
   },
-  "com/android/tools/analytics-library#shared/31.7.2": {
+  "com/android/tools/analytics-library#shared/31.7.3": {
    "jar": "sha256-yte7j5agR6XvehOxyDA0FCKenVByCWRuw7Y6ZIYeHOE=",
-   "pom": "sha256-HrmdoNGhdtIgvidf8ARgZBDLlHpNdUFKaBAFJLOow4g="
+   "pom": "sha256-XqiMevFXcLSVBzsH77c1WWVGL3JUnJk9+xnz7u2TCfI="
   },
-  "com/android/tools/analytics-library#tracker/31.7.2": {
+  "com/android/tools/analytics-library#tracker/31.7.3": {
    "jar": "sha256-4flUlzpHM/dgJ6X5b6RUctw8wi0nsdyT8/5qRqdWgb4=",
-   "pom": "sha256-cqrveu3eQlqUxtXMt09Qcmfjjt+3GuqpyD2gFexBMGc="
+   "pom": "sha256-1ag5OTcKdMumfmDfbPGnP3cwJWLCaxMbJikc2AX/iy8="
   },
-  "com/android/tools/build#aapt2-proto/8.7.2-12006047": {
-   "jar": "sha256-yiM9kx8k9C69fjjvSwFU97qShAHuuhpx1xFMK4sVI3I=",
-   "module": "sha256-WUBXRxZ4oa78DSpch+nQYa2hE56o+mBfmMa3mtp/7Ts=",
-   "pom": "sha256-QYCpSSeK8+D+cSUssDv722/6CNTnSUBtD7xnN2jaPyk="
+  "com/android/tools/build#aapt2-proto/8.7.3-12006047": {
+   "jar": "sha256-sy99Syl1rJ7n8GBUwY8f6p2gRdwaYf9Dbs9UNIADYwI=",
+   "module": "sha256-vElUf3eyh2nNyoQZjS/s4dZZSikY0RyrPPSxu1eRXis=",
+   "pom": "sha256-u0XfDcUZLK+jKKGwxaxQJDjeJPM+jvQdyYNt2IzZ8Do="
   },
-  "com/android/tools/build#aaptcompiler/8.7.2": {
-   "jar": "sha256-lj8abX8TYfI+RT9Bd+wQVPqlzQ1V5vn3c9hn8IhfwEU=",
-   "module": "sha256-gY8GpdWl5kiO9YSC/6Kr68cVem/vYZARvpuMFAYEWd8=",
-   "pom": "sha256-p3dFTXMlI4OOOhVGMRYVFBIla2G3KWzMILYnG1xYvY4="
+  "com/android/tools/build#aaptcompiler/8.7.3": {
+   "jar": "sha256-RwYuueVJfgdClGUo/ZPDiGdz3SM5BZMV9jFtXAXXza8=",
+   "module": "sha256-Pfe+D8ZksWVlQoGEyMu0DI8iMiojO0qCINu9bTmTU68=",
+   "pom": "sha256-yhzBgzCbhrtVFahbPJlUgg1jw50AHMdZCCoTGi0vfhY="
   },
-  "com/android/tools/build#apksig/8.7.2": {
+  "com/android/tools/build#apksig/8.7.3": {
    "jar": "sha256-wHDtE5RinXRkGqCQb2Cy/6Hud+Y2ah+TQ39ZcXsa64k=",
-   "pom": "sha256-0QaOHB2J/VPmVKdvmag2eIo6tyMEMktuKYK22J0BR5E="
+   "pom": "sha256-pouibUpuejW77i/lFGYBRubCshcUa5wahrW1q62Zo8k="
   },
-  "com/android/tools/build#apkzlib/8.7.2": {
+  "com/android/tools/build#apkzlib/8.7.3": {
    "jar": "sha256-HBpn1vTxhkJ6wWbrqg3YZ/WV1RRPySUlKwX/udGhVrc=",
-   "pom": "sha256-+Vo1Yrq5+yJH1mUV11BNGAAUEDhkMDaN7Hb5GMlnaPk="
+   "pom": "sha256-fDrDehKu9BN7cxbt6jXl3zKmEEjYu6jdNJA7xIUxp90="
   },
-  "com/android/tools/build#builder-model/8.7.2": {
-   "jar": "sha256-RkgBANdcOWwtzwRqS7Je83VvZpvEs87QtnRBVy1MidI=",
-   "module": "sha256-f66ACHV/AddPO2Gxst1XZj1jwDvDrND2uHZGmOWo/9o=",
-   "pom": "sha256-JnhzHNlgHzbi9kWcxuIjHUH5lI0lzgPkzZQR4yudrDA="
+  "com/android/tools/build#builder-model/8.7.3": {
+   "jar": "sha256-ABjH3SyraW4H8UC7HcjAsOyTtr8ZXpOHBDAQrIlNt9c=",
+   "module": "sha256-thR6gFeGPiAZR1wG9A7W9MHHU6kzTXU4RNgdNfEHXH8=",
+   "pom": "sha256-TeLf91xue+6OP/9JYo08LwfY0uriXkntj9pkwgM1ssU="
   },
-  "com/android/tools/build#builder-test-api/8.7.2": {
-   "jar": "sha256-+jL/JjBTSAwtICP9OhlbA13Q6YuT7oT91Zl+46LHp8o=",
-   "module": "sha256-PsegoYlTeeQvi4Ou0N4pAMYCtbnZPAWllIh/AKCj+WA=",
-   "pom": "sha256-HNMeW4I/5062W63lg35Zs68e74ex/4MdKmiIF1QaNwk="
+  "com/android/tools/build#builder-test-api/8.7.3": {
+   "jar": "sha256-d43ZwX5VlAHIDbCOvKtny3c6Q95mV0F7QyCWDSlrm0A=",
+   "module": "sha256-6iyiLxBrb83jr26EH204l4KmkywivcgIT3vWLdyFLZU=",
+   "pom": "sha256-GKBnNBY92tqv7Vp8Gim4HwGV+yj12CogkU9UnszCNRU="
   },
-  "com/android/tools/build#builder/8.7.2": {
-   "jar": "sha256-8p9ibOnkHd+vMFQBOXqITloxEmpB/Rj0D9thylRhAww=",
-   "module": "sha256-EfWL/6/TpHkm9wsk4pAxnB/+WBoKXIR4EcnssFluasY=",
-   "pom": "sha256-PLR1LKU9qfSgjooty2N4jfFFniNz6pU0n5j7huSiuns="
+  "com/android/tools/build#builder/8.7.3": {
+   "jar": "sha256-LQrANphsDyVrnzJ4EMJcHd5tWDmVZYDTKD4ODxRsuSY=",
+   "module": "sha256-iQxY1qte99ABTaqN3zj9W2iqStY8m7TdQl2jPqZAB7M=",
+   "pom": "sha256-9E/DMAcOdQDMrwmvaHWC2LSYq6oHD01qwzfLvR+MLY8="
   },
   "com/android/tools/build#bundletool/1.17.1": {
    "jar": "sha256-OS/TsJm9grEWyHcquPxBOZhKkRCKZD+N/J7ilkiBitg=",
    "pom": "sha256-fN0zdkTVI/5gz7YyQQxrf7fZgu7FMnDdvt/xwmMzVF0="
   },
-  "com/android/tools/build#gradle-api/8.7.2": {
-   "jar": "sha256-ohzomuUaP3MzNyVcKbHVESBN0ZOuUoD3Wk2B0hVMv1I=",
-   "module": "sha256-yph0Jjvn5igYSQivBtIwrGTLWrXKCv5F65GmvRznx2A=",
-   "pom": "sha256-xj3pBlGK6+VhHshZdZO9qtHkck+ytM3J1rCVzHXmSr8="
+  "com/android/tools/build#gradle-api/8.7.3": {
+   "jar": "sha256-hprfdeqPW+dneFD05w8iGkB+fvKJNMWLHY0esh1/ukU=",
+   "module": "sha256-OepMCIspW44jS5K3k2t3dlDnH7wg2ofe94LZiC43nX8=",
+   "pom": "sha256-HIaQJiRJI7kZvi/yI0ViZ6oFbYuUwmA8VZ9TS8bmSyM="
   },
-  "com/android/tools/build#gradle-settings-api/8.7.2": {
-   "jar": "sha256-r2oaF8zcVhvhBB7f7RNtot3euvcivJVOEZ8uBhpIONQ=",
-   "module": "sha256-Uy6JVY4zp+pA2fj0NIrekj8WZhIkxkV6DKHMZPo0ru0=",
-   "pom": "sha256-Md0thmxB4ku8c32fjuW8bBIhFmhXyUNKSfKyZ3Gt0EQ="
+  "com/android/tools/build#gradle-settings-api/8.7.3": {
+   "jar": "sha256-iocRuifg6LclvUuSsWsI0Oo2QTM2T90v2ba+BfKqhDg=",
+   "module": "sha256-MYEyOZi0ef+3B9x3tSpRxNiC3dHrRUcN34OTcDjMrk8=",
+   "pom": "sha256-ZNLS4K6Z8yIA0Hlvd2SsPes2fC7YhuuA5D+4D8T9gHI="
   },
-  "com/android/tools/build#gradle/8.7.2": {
-   "jar": "sha256-kGyVRG0MGZurpmCORLVJJCoPMmNfzUOvplY3yqLUk/Y=",
-   "module": "sha256-ZpeR3shz+2H44JOKpZRVlsy4SiBx5AnlW1tbFbb2pBQ=",
-   "pom": "sha256-LRFC0n6qSZVMdPfbABzhRQlgG8IgL0jrSs16cxnDG0g="
+  "com/android/tools/build#gradle/8.7.3": {
+   "jar": "sha256-q7T56SyYOL2ZiboFlo7IkhieFuI/Qq26LgY4Q9oEBw0=",
+   "module": "sha256-FvTIe08bezuZs9vCN9wP4sWmtqazFDukbko1sduZamU=",
+   "pom": "sha256-wQoZM9ibEaV1k9KGUw1/uYhPYq7Rr8Y5ChF7qmu3vkw="
   },
-  "com/android/tools/build#manifest-merger/31.7.2": {
-   "jar": "sha256-g+a/vHleFh7llgkXDpUuNZGuqGyJXBGevqRk6lP59QA=",
-   "module": "sha256-XYlnGbfMPK7aw1a4/BLqON3QFy3laJ8/e7dpMgNGnpg=",
-   "pom": "sha256-pagwwHgWGZT/NBRif8b8saon9ZxfXrK1L/46D5i7i4E="
+  "com/android/tools/build#manifest-merger/31.7.3": {
+   "jar": "sha256-8ablatvVV9a/NER6Yv9GgGQseZw5ekvBSoEla9lh5qs=",
+   "module": "sha256-93zlOCbQOzqLzZQPDDqyx+XcTfQE8EhY/Icksmr+dhw=",
+   "pom": "sha256-P5EszR/cRhV/9beBBi5ZfrrBQ66t/li8NFYiaSYE/vk="
   },
   "com/android/tools/build#transform-api/2.0.0-deprecated-use-gradle-api": {
    "jar": "sha256-TeSj0F4cU0wtueRYi/NAgrsr0jLYq7lyfEMCkM4iV0A=",
@@ -764,61 +886,61 @@
    "module": "sha256-NsJVdrGZk982AXBSjMYrckbDd3bWFYFUpnzfj8LVjhM=",
    "pom": "sha256-M7F/OWmJQEpJF0dIVpvI7fTjmmKkKjXOk9ylwOS6CEI="
   },
-  "com/android/tools/ddms#ddmlib/31.7.2": {
+  "com/android/tools/ddms#ddmlib/31.7.3": {
    "jar": "sha256-DX71OCP2ohuAfzmPDQOaXd4YS1jFWJYlYmykqj1hCO0=",
-   "pom": "sha256-ge+WpZRhtLmdMSBSNnHhbIzzy/q9ARixnnVgtZcLYJ0="
+   "pom": "sha256-0+dYGViVu1uhe0Br5b39hbk0V528U2szLRer/SgKmgY="
   },
-  "com/android/tools/layoutlib#layoutlib-api/31.7.2": {
+  "com/android/tools/layoutlib#layoutlib-api/31.7.3": {
    "jar": "sha256-mLrjb/BR4RTdTu9e/6gPvl5VKUT0IzzokhYNos2e6u0=",
-   "pom": "sha256-VtfZFwAPKmp8g884n+aC4KawfLysJXX8ze4L8ScncGE="
+   "pom": "sha256-s9ld8hNWzmZtc826aillJMmv/zm9H/kVD9GdtYn5phI="
   },
-  "com/android/tools/lint#lint-model/31.7.2": {
+  "com/android/tools/lint#lint-model/31.7.3": {
    "jar": "sha256-n0wIehmRdFIdG8e4/wX/FIT3cPRRi3/Z9trmwmGILb0=",
-   "pom": "sha256-1M8hv1CrYQinX1s9DLojlvzEaEhfuHjvTGmWKdwy1rY="
+   "pom": "sha256-Lqpa42GJupKb53yniPVFmZQChfJdDBQiQa2Nf91EEio="
   },
-  "com/android/tools/lint#lint-typedef-remover/31.7.2": {
+  "com/android/tools/lint#lint-typedef-remover/31.7.3": {
    "jar": "sha256-W09IUhXKTYbvIxn8OYtfIlHmL1RGvF/Q4AZTZI3d4xg=",
-   "pom": "sha256-n2H8dvOXG3W++jZyBxKSUvxdMp1mKSpTO04vDg/FpzY="
+   "pom": "sha256-ErBrHJ2XeHgf4jNo5yMXb2bw6XZBklWAougNL4cNLOk="
   },
-  "com/android/tools/utp#android-device-provider-ddmlib-proto/31.7.2": {
+  "com/android/tools/utp#android-device-provider-ddmlib-proto/31.7.3": {
    "jar": "sha256-2p8/Pa4mVEyQZoVJWEdl1YVKh8Ql0s/ld80002AOoJc=",
-   "pom": "sha256-fceVfuEAeETkitNQUrJh7EZ8jj0mc055gHXWDl0txrc="
+   "pom": "sha256-TKEqyOBl5PQAKdpLZoLIGZBEZOhStTqoF8yGhEJ5rko="
   },
-  "com/android/tools/utp#android-device-provider-gradle-proto/31.7.2": {
+  "com/android/tools/utp#android-device-provider-gradle-proto/31.7.3": {
    "jar": "sha256-rSNCux1vlVY0AKMiST6hwinLk985RPEmG3OZ9xhJQEk=",
-   "pom": "sha256-b7wYgVZ6Ij0h8MU4FpxFRTqgTuZoarSxSTIaNpIdKH8="
+   "pom": "sha256-89rOHUayZc2PgmTKeGFhIHPI22KZyZq9zmurrDn/dao="
   },
-  "com/android/tools/utp#android-device-provider-profile-proto/31.7.2": {
+  "com/android/tools/utp#android-device-provider-profile-proto/31.7.3": {
    "jar": "sha256-ENEAztXQg3FMHGi7uxC7N16FRvkqsOQhnA5KX/KYEV4=",
-   "pom": "sha256-NCYLH8BzJ0AW4K+jqJzkCnTAlTnOKDU170uwn6nUiZo="
+   "pom": "sha256-ibF1CEo3zG84da9WhciII3T1bLbjvY3ET4l/XNxhQ+k="
   },
-  "com/android/tools/utp#android-test-plugin-host-additional-test-output-proto/31.7.2": {
+  "com/android/tools/utp#android-test-plugin-host-additional-test-output-proto/31.7.3": {
    "jar": "sha256-OEUGlN5jKMLEy6aW+cBOzdXOaVI1X2jDoi+VQdHWVG8=",
-   "pom": "sha256-HZVLjspjr1oTeqIYvZBmn6pLPS6fKJpkEU3w6LI6wWM="
+   "pom": "sha256-qodWHuOIALsRktVqPtxgRl2sbb+nOjRajMsUsPTolEc="
   },
-  "com/android/tools/utp#android-test-plugin-host-apk-installer-proto/31.7.2": {
+  "com/android/tools/utp#android-test-plugin-host-apk-installer-proto/31.7.3": {
    "jar": "sha256-VD62yNcrLtdFH46TnV2AiQVm8UvCa335yDR1BrJY164=",
-   "pom": "sha256-Wj7az0WoDtusdGLVwroPciKVO4ER9naXzOgVH39iP7E="
+   "pom": "sha256-C40e2YLnqzbpWKY7yXXlsxqY9sa6b5L8r8IsaSu0oI8="
   },
-  "com/android/tools/utp#android-test-plugin-host-coverage-proto/31.7.2": {
+  "com/android/tools/utp#android-test-plugin-host-coverage-proto/31.7.3": {
    "jar": "sha256-77TXAUqqc1UkagfC5DeiIx+yUlQP8bzmhyyI3I2onRI=",
-   "pom": "sha256-z95c2bXo9Uha7d8ExVVzwPdFvRh0wJDWdb6tVX8rAuQ="
+   "pom": "sha256-TdzGtt9MkgcQNa4T+YDgX5vS5uO2zAU+CecLHVNzsbM="
   },
-  "com/android/tools/utp#android-test-plugin-host-emulator-control-proto/31.7.2": {
+  "com/android/tools/utp#android-test-plugin-host-emulator-control-proto/31.7.3": {
    "jar": "sha256-rt7F7EYn2JjMzfQtgDjbIOukSVdTxT0bCzeHNEkcr18=",
-   "pom": "sha256-ewlMa3tMgyeIeTNY8/gQ7t+oWkKRxCjGIyYE3Q30yVE="
+   "pom": "sha256-ontLxj8vc/eltbV3XTgQg/rdHSD7/uBxKnEwuINJrt0="
   },
-  "com/android/tools/utp#android-test-plugin-host-logcat-proto/31.7.2": {
+  "com/android/tools/utp#android-test-plugin-host-logcat-proto/31.7.3": {
    "jar": "sha256-kSkCS9jjg1O8o+sm39jjYo4FjVfW6dhFH/w18BZ1HmM=",
-   "pom": "sha256-/DgckYxfXZ7Do8/3tSB2508CJgWZs6KaR9ybjfNGgLU="
+   "pom": "sha256-GuVOX5PNbg0Pj0/i5BzP7rP57Zlswh6ndJQg6/miPYM="
   },
-  "com/android/tools/utp#android-test-plugin-host-retention-proto/31.7.2": {
+  "com/android/tools/utp#android-test-plugin-host-retention-proto/31.7.3": {
    "jar": "sha256-PbjtOO9JtpTK6kZq4i47Ns7clVezWJ0OB8DN2DKUWRw=",
-   "pom": "sha256-nMDyQxX/ewv9HxsCAFmGxbRSMbQZm1ddUY6uN/SXAhw="
+   "pom": "sha256-02L49Q+9HN7o3JL3ny6QGrgpcNXU4JoZrheUbFbAiEw="
   },
-  "com/android/tools/utp#android-test-plugin-result-listener-gradle-proto/31.7.2": {
+  "com/android/tools/utp#android-test-plugin-result-listener-gradle-proto/31.7.3": {
    "jar": "sha256-y99xvKYOFMMOeyz0uQ8PCj6ME498rdh0sNnArgguAnQ=",
-   "pom": "sha256-zvNh4UxGVOKXJBHYPNscXKzTkkjwe0ABaN5/RF/r5n0="
+   "pom": "sha256-Y+Uvd4WIRAvG2qmqMVia6fUrP6WyittRDHOfD/S40rw="
   },
   "com/google/android/datatransport#transport-api/3.0.0": {
    "pom": "sha256-FTe+vUTaLrfjvnP8QlnhEW8qaKUwX0/iPGzqmm+E95E="
@@ -897,8 +1019,8 @@
   "com/google/firebase#firebase-annotations/16.2.0": {
    "pom": "sha256-CFsRHeSXHLO5OP+QAMyAeQEE/WmlE0doTftybmnoUko="
   },
-  "com/google/firebase#firebase-bom/33.5.1": {
-   "pom": "sha256-qmUG1IFF8L6ttoh2vcA7dkaxZFC1OVEqtUm7yOe6JTs="
+  "com/google/firebase#firebase-bom/33.7.0": {
+   "pom": "sha256-H7NV4LJtEBrZv2OJ8hT9I76JNYSiOEBakHzZoiSy670="
   },
   "com/google/firebase#firebase-common-ktx/21.0.0": {
    "pom": "sha256-wn7MtIuViBFtb9MvRle8Wd+FUAJDIpNVjbuX6YeK3rg="
@@ -924,11 +1046,11 @@
    "module": "sha256-/vKMVYn+7ogZWmq5SylhBAL4dVQRoTUXbdXZSASY7gQ=",
    "pom": "sha256-1N7+UvJE/0C7+enGSoroyoocJs3y5lZ1fAY1CuUgeI4="
   },
-  "com/google/firebase#firebase-crashlytics-ktx/19.2.1": {
-   "pom": "sha256-4z68t3jNh55vkF/z8CDvpxd2s1WxexwI8HyHnKnEayQ="
+  "com/google/firebase#firebase-crashlytics-ktx/19.3.0": {
+   "pom": "sha256-5QV2A9i/q9GLgmhHHU8GsMm8Jd/PHnrJxbWAuwyvwHA="
   },
-  "com/google/firebase#firebase-crashlytics/19.2.1": {
-   "pom": "sha256-8gfVXglDfRP0ZlCCRTDCFVAPS3g8iFPO4iBEekUfaHU="
+  "com/google/firebase#firebase-crashlytics/19.3.0": {
+   "pom": "sha256-OohozhqV7KEoGresnvfOWxPYfWZ/nhaBnDqarrToAQM="
   },
   "com/google/firebase#firebase-encoders-json/17.1.0": {
    "pom": "sha256-yCPL7XoOdb8w/tu6Qv8cDIdS49wW7cz30PLl1stpx6g="
@@ -954,8 +1076,8 @@
   "com/google/firebase#firebase-measurement-connector/20.0.1": {
    "pom": "sha256-exiY9N12nBHKu6lwJUbWiAEV6B191v8ra+JI7hVtyLw="
   },
-  "com/google/firebase#firebase-sessions/2.0.6": {
-   "pom": "sha256-VtizN1WQ+rqBl1T0uI535GODGqQe0xffqx52hvGYXbU="
+  "com/google/firebase#firebase-sessions/2.0.7": {
+   "pom": "sha256-PDXwhw3gmljzk4Zl36y4QDougmT0fSao7cDlg302NHc="
   },
   "com/google/firebase/crashlytics#com.google.firebase.crashlytics.gradle.plugin/3.0.2": {
    "pom": "sha256-T51Vb0qwfPielD9NqD+p8nW4v02PZEKrG15fuwm5qdw="
@@ -1011,196 +1133,189 @@
   "com/google/code/gson#gson-parent/2.10.1": {
    "pom": "sha256-QkjgiCQmxhUYI4XWCGw+8yYudplXGJ4pMGKAuFSCuDM="
   },
+  "com/google/code/gson#gson-parent/2.8.9": {
+   "pom": "sha256-sW4CbmNCfBlyrQ/GhwPsN5sVduQRuknDL6mjGrC7z/s="
+  },
   "com/google/code/gson#gson/2.10.1": {
    "jar": "sha256-QkHBSncnw0/uplB+yAExij1KkPBw5FJWgQefuU7kxZM=",
    "pom": "sha256-0rEVY09cCF20ucn/wmWOieIx/b++IkISGhzZXU2Ujdc="
   },
-  "com/google/devtools/ksp#com.google.devtools.ksp.gradle.plugin/2.0.21-1.0.26": {
-   "pom": "sha256-Z2JdXXdbvXnCpO5wWNDyGeskBBs6Dqyl60p6XExoRC4="
+  "com/google/code/gson#gson/2.8.9": {
+   "jar": "sha256-05mSkYVd5JXJTHQ3YbirUXbP6r4oGlqw2OjUUyb9cD4=",
+   "pom": "sha256-r97W5qaQ+/OtSuZa2jl/CpCl9jCzA9G3QbnJeSb91N4="
+  },
+  "com/google/devtools/ksp#com.google.devtools.ksp.gradle.plugin/2.1.0-1.0.29": {
+   "pom": "sha256-BU0VQVgnkIeWCnbSwDxUzpIGoyxkR1bQAcHUSJaVzCc="
   },
   "nl/littlerobots/version-catalog-update#nl.littlerobots.version-catalog-update.gradle.plugin/0.8.5": {
    "pom": "sha256-a+z8hpHftExSYVqCqWeS8TQBpXXleMkBkR1/qjMPgoo="
   },
-  "org/gradle/kotlin#gradle-kotlin-dsl-plugins/4.5.0": {
-   "jar": "sha256-Ga92VnnptJN0uyg6xE81O4EJrZz+ZmjO1tmmZFVA4vo=",
-   "module": "sha256-G2X3c4EI7gxE5qUNjMJUpPHFpzmAtuh7D14uxMt6qDY=",
-   "pom": "sha256-D4Du3/O101e+rs5h8enK1Le/b4EVrWRIfYp2x/GwDBw="
+  "org/gradle/kotlin#gradle-kotlin-dsl-plugins/5.1.2": {
+   "jar": "sha256-tYw+XDWgAln9QC3r89pHqjrQhcP0vnL5AuoSYbNQGa4=",
+   "module": "sha256-CPnVxzwOvolk4aq3z59G93inhCcxnZJ52ZKoRBPIXPM=",
+   "pom": "sha256-Y4Th1GwfBKl4Go/Pl6nFQ5YPNNoKZ/XQI2x8EubcvqU="
   },
-  "org/gradle/kotlin/kotlin-dsl#org.gradle.kotlin.kotlin-dsl.gradle.plugin/4.5.0": {
-   "pom": "sha256-WPAIDJzwTgVq1U0Ok91KI0KGXnihMR6TVAVk90wgDjc="
+  "org/gradle/kotlin/kotlin-dsl#org.gradle.kotlin.kotlin-dsl.gradle.plugin/5.1.2": {
+   "pom": "sha256-1JPwqwDRfMB4Zduo3oQAo5CJ1SpxzkFtyQOlEsXe1V0="
   },
-  "org/gradle/toolchains#foojay-resolver/0.8.0": {
-   "jar": "sha256-+Q5pNRY46QueyYSOdZ0hhjWQfAklQRkRUAN7CyLlFAw=",
-   "module": "sha256-jDzPVNoHLGSkDgaIKqplIzbLKe7C6iMPBtaEOrs4TVE=",
-   "pom": "sha256-pxZyrK0MCu4576V1P1yU+aSjWh2sBl4ii8rDQt6nxUg="
+  "org/gradle/toolchains#foojay-resolver/0.9.0": {
+   "jar": "sha256-woQImj+HVX92Ai2Z8t8oNlaKpIs/5OKSI5LVZrqBQXY=",
+   "module": "sha256-huXl1QMWJYbAlW/QKippt22nwHIPSuAj82bRkaqXtLg=",
+   "pom": "sha256-wdtMSmUHZ5Y7dl/Q3d7P4eqLjp9kQo+H3iB/V48DeOc="
   },
-  "org/gradle/toolchains/foojay-resolver-convention#org.gradle.toolchains.foojay-resolver-convention.gradle.plugin/0.8.0": {
-   "pom": "sha256-O2ciN72cwejoyobvWnkgpnj2nQTS9L+9DFouedRcXLU="
+  "org/gradle/toolchains/foojay-resolver-convention#org.gradle.toolchains.foojay-resolver-convention.gradle.plugin/0.9.0": {
+   "pom": "sha256-23zxG+5ohO+yiQQTn2LAD4tFhT5gwPQXFc9pV2tr/fA="
   },
   "org/jetbrains#annotations/13.0": {
    "jar": "sha256-rOKhDcji1f00kl7KwD5JiLLA+FFlDJS4zvSbob0RFHg=",
    "pom": "sha256-llrrK+3/NpgZvd4b96CzuJuCR91pyIuGN112Fju4w5c="
   },
-  "org/jetbrains/compose#org.jetbrains.compose.gradle.plugin/1.7.0": {
-   "pom": "sha256-+aUsGbpqYxZ/gnuysLo8caiIRbUNYy7CFO8j09D+NAE="
+  "org/jetbrains/compose#org.jetbrains.compose.gradle.plugin/1.8.0-alpha01": {
+   "pom": "sha256-RjuKuiafQ+cF7RlrWzU/yDaYOho1AOObOhI+RSR2MoM="
   },
   "org/jetbrains/intellij/deps#trove4j/1.0.20200330": {
    "jar": "sha256-xf1yW/+rUYRr88d9sTg8YKquv+G3/i8A0j/ht98KQ50=",
    "pom": "sha256-h3IcuqZaPJfYsbqdIHhA8WTJ/jh1n8nqEP/iZWX40+k="
   },
-  "org/jetbrains/kotlin#kotlin-android-extensions/1.9.24": {
-   "jar": "sha256-4z5UUlSR0ZgdRODKmnxTIWh91QRDPsVJZhqb5UYKEW4=",
-   "pom": "sha256-6QmjYHLn/lbQULgKdXEDwdP4dz+2wb0GcrxKr7hRCEs="
-  },
-  "org/jetbrains/kotlin#kotlin-assignment/1.9.24": {
-   "module": "sha256-qa+tevGbZXAv892pBdPJt/mem9rqadY1+s2f3mi7VQU=",
-   "pom": "sha256-U5l+9NCcNhmm32TaPftTdngenYSMck+DLIDPCoCjLA8="
-  },
-  "org/jetbrains/kotlin#kotlin-assignment/1.9.24/gradle82": {
-   "jar": "sha256-897/fRYVZp9m+jeTnLZJBOex+LBgNReZDH8IEs40oNs="
-  },
-  "org/jetbrains/kotlin#kotlin-build-tools-api/1.9.24": {
-   "jar": "sha256-ZUX99qL/t4jN3O3KymMiOdx+XmHD90SCNzXjse2cG1Q=",
-   "pom": "sha256-efIYZmDsHYeQhu4jEEeY2M1PthcsJ5xeVuAsqeVbxHU="
+  "org/jetbrains/kotlin#kotlin-assignment/2.0.21": {
+   "module": "sha256-8638yrZURNtqqzwNfSVoZG7AyS8kWCh/KLKu5POXNtw=",
+   "pom": "sha256-QBfCQqfb3Oca6ApXB7S/OyOoIr8jpodahFp7UTYhzQ8="
   },
-  "org/jetbrains/kotlin#kotlin-compiler-embeddable/1.9.24": {
-   "jar": "sha256-5x/xnmsUGrhakyj9AQlBUxowJUMCa9QkTJWtwgjVAfY=",
-   "pom": "sha256-1w0fiFkkQ/R1eVFUVqTWwxBRztoK0RRGkjrK/kwMldE="
+  "org/jetbrains/kotlin#kotlin-assignment/2.0.21/gradle85": {
+   "jar": "sha256-USUeNCELiNTJCAXKZS6Xe93IR4OkVAY5ydIQkJhbrOY="
   },
-  "org/jetbrains/kotlin#kotlin-compiler-runner/1.9.24": {
-   "jar": "sha256-g4Q5dMH/0NNmbTxkk0Hb/TB32eFAZlVKakR7laMB3S0=",
-   "pom": "sha256-wb508udfB+SamqaJA+DctogA0iRkBBi0hHfuQsvDWQQ="
+  "org/jetbrains/kotlin#kotlin-build-statistics/2.0.21": {
+   "jar": "sha256-gBILdN8DYz1veeCIZBMe7jt6dIb2wF0vLtyGg3U8VNo=",
+   "pom": "sha256-/iTcYG/sg+yY3Qi8i7HPmeVAXejpF8URnVoMt++sVZ0="
   },
-  "org/jetbrains/kotlin#kotlin-daemon-client/1.9.24": {
-   "jar": "sha256-WIqveo7Y55uL8+qLknj/Enii1ZKFpF4Jjxz8v7Dc080=",
-   "pom": "sha256-tv4ne9GuP/zAzriOxmZZmHpc0TeaiXaDEvXe3x8uH+U="
+  "org/jetbrains/kotlin#kotlin-build-tools-api/2.0.21": {
+   "jar": "sha256-j8orSvbEzyRWXZp/ZMMXhIlRjQSeEGmB22cY7yLK4Y4=",
+   "pom": "sha256-zL2XaTA2Y0gWKVGY5JRFNPr7c9d4+M1NQ588h7CQ9JQ="
   },
-  "org/jetbrains/kotlin#kotlin-daemon-embeddable/1.9.24": {
-   "jar": "sha256-F3vIsqQHbcznh4rQ2P0HFjrzF44/qQ7mPU9zO7R7/ck=",
-   "pom": "sha256-T7V/xqxyCVGzIkd0s7sqVFSelj0vTf3GhB6Ex77WKrE="
+  "org/jetbrains/kotlin#kotlin-compiler-embeddable/2.0.21": {
+   "jar": "sha256-n6jN0d4NzP/hVMmX1CPsa19TzW2Rd+OnepsN4D+xvIE=",
+   "pom": "sha256-vUZWpG7EGCUuW8Xhwg6yAp+yqODjzJTu3frH6HyM1bY="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-annotations/1.9.24": {
-   "jar": "sha256-syBxajMCclSau65oGoD14P5YBLo5TQ8kW1s3f6JWNVk=",
-   "pom": "sha256-fHb3hHzJ5bWOGoJbbqAZV7QoHpHmzXBcFmy+afvDtYs="
+  "org/jetbrains/kotlin#kotlin-compiler-runner/2.0.21": {
+   "jar": "sha256-COYFvoEGD/YS0K65QFihm8SsmWJcNcRhxsCzAlYOkQQ=",
+   "pom": "sha256-+Wdq1JVBFLgc39CR6bW0J7xkkc+pRIRmjWU9TRkCPm0="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-api/1.9.24": {
-   "jar": "sha256-LV53JHoKf1klIL64gx6OPrl0m/OIhfgv+9Y8f/BRPhI=",
-   "module": "sha256-kB+s0LsPLdJ9XzvJDkQvJ3OrEuHOcgnT78HlhWNsfWQ=",
-   "pom": "sha256-r9FlfZ0Vx2BxZ1InnZEdG73PjfTPXZYEUGHjCunBMX4="
+  "org/jetbrains/kotlin#kotlin-daemon-client/2.0.21": {
+   "jar": "sha256-Nx6gjk8DaILMjgZP/PZEWZDfREKVuh7GiSjnzCtbwBU=",
+   "pom": "sha256-8oY4JGtQVSC/6TXxXz7POeS6VSb6RcjzKsfeejEjdAA="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-api/1.9.24/gradle82": {
-   "jar": "sha256-LV53JHoKf1klIL64gx6OPrl0m/OIhfgv+9Y8f/BRPhI="
+  "org/jetbrains/kotlin#kotlin-daemon-embeddable/2.0.21": {
+   "jar": "sha256-saCnPFAi+N0FpjjGt2sr1zYYGKHzhg/yZEEzsd0r2wM=",
+   "pom": "sha256-jbZ7QN1gJaLtBpKU8sm8+2uW2zFZz+927deEHCZq+/A="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-idea-proto/1.9.24": {
-   "jar": "sha256-hR4BJ+5ixRDpf4UB6Q/V6yTQ15bHCcv5SvM5R0Fre/4=",
-   "pom": "sha256-3gafD+sze0Nbc/GdKaISONBW5oegumvivczlmvqSa7Y="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-annotations/2.0.21": {
+   "jar": "sha256-W0cHoy5GfvvhIsMY/2q9yhei/H2Mg/ZgN8mhILbcvC8=",
+   "pom": "sha256-P+CLlUN7C074sWt39hqImzn1xGt+lx1N+63mbUQOodg="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-idea/1.9.24": {
-   "jar": "sha256-jRr4djLZUUjxIqn6CuKQPBnub6t9AeAX924NLJoCLCA=",
-   "module": "sha256-4Jx9wdImjqtl5EGtLjgWDzGHsNjAv5zxrUyF+nUjm6Q=",
-   "pom": "sha256-aTnfzQ6JgI3AA25alaOPcb+EKF53bpEFIdVWJnp8sMc="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-api/2.0.21": {
+   "jar": "sha256-Uur1LOMDtSneZ6vDusE+TxNZY1dUPfqDHE1y0tYxDlA=",
+   "module": "sha256-z29dNExVVVS/rGQFHq0AhcvUM4Z2uqP8h7UD6eSrvjQ=",
+   "pom": "sha256-gV5yqZ4ZFD1mLSTkYlKlnOdWMC18W9/FlIF9fMexI3g="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-model/1.9.24": {
-   "jar": "sha256-VbEQENUcmcMXybbvXpVJrUhXEhjN5hvYRIGMti0aPxk=",
-   "module": "sha256-cQXlShB2dqp9KAzFqUl0QX4qO1cD1w3WH8yr6wccSug=",
-   "pom": "sha256-rquP4uqM+lwumZi1/nU4MaeYfCx4Q6U1MjYqB/pvABg="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-api/2.0.21/gradle85": {
+   "jar": "sha256-Uur1LOMDtSneZ6vDusE+TxNZY1dUPfqDHE1y0tYxDlA="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin/1.9.24": {
-   "module": "sha256-txNZQoRrVH+xtZaGQXBGPC81+hW1qtkzX60P/YamE3s=",
-   "pom": "sha256-ilwTAHAhV//cHyV1hDZZbsVsM3Z8GqLouOskamWs9SM="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-idea-proto/2.0.21": {
+   "jar": "sha256-UzVXQrV7qOFvvfCiBDn4s0UnYHHtsUTns9puYL42MYg=",
+   "pom": "sha256-OMyaLLf55K/UOcMQdvgzFThIsfftITMgCDXRtCDfbqs="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin/1.9.24/gradle82": {
-   "jar": "sha256-6K7ZqBLmU2zu+z7VaPE0ZPoF8ka/0TaTONZDyDKUAks="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-idea/2.0.21": {
+   "jar": "sha256-wfTqDBkmfx7tR0tUGwdxXEkWes+/AnqKL9B8u8gbjnI=",
+   "module": "sha256-YqcNAg27B4BkexFVGIBHE+Z2BkBa6XoQ2P2jgpOI0Uk=",
+   "pom": "sha256-1GjmNf3dsw9EQEuFixCyfcVm6Z1bVIusEMIjOp7OF74="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugins-bom/1.9.24": {
-   "module": "sha256-BEh8cNHIzCkBwDdNgarX+k/Rp5NeJa200LH69WkKzNs=",
-   "pom": "sha256-wqVTvkQFNLjTMOV69hNjc1WLXgIPppzPsDsuWDx1nAA="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-model/2.0.21": {
+   "jar": "sha256-lR13mJs1cAljH/HvsSsBYczzKcUpxUalKfih0x+bwDw=",
+   "module": "sha256-6qn9n4b71E/2BwoZfce90ZgPDUHo20myUoA9A6pMVaw=",
+   "pom": "sha256-5RVeYOyr2v1kUmVKaYALyyp37n0fxucH+tOo5p8HTCw="
   },
-  "org/jetbrains/kotlin#kotlin-klib-commonizer-api/1.9.24": {
-   "jar": "sha256-U791bL22Uj3LTA16syrLZBR5bBz0nOQxvkC3DMV9tUk=",
-   "pom": "sha256-6pO4z4DdKXdKf7GEeclxH7uWPqhqwjq2FOepQAUsZ34="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin/2.0.21": {
+   "module": "sha256-D5iXoGwHo+h9ZHExzDSQofctGuVMEH8T9yJp1TRLCHo=",
+   "pom": "sha256-RenM7OM+TY36mUHMkS81RYIBqdPwQ3IMMket3lf0f/Y="
   },
-  "org/jetbrains/kotlin#kotlin-native-utils/1.9.24": {
-   "jar": "sha256-I1WvMJo7FgeymmF02Fe05umxs2EH1sHvu8PMSbpDRQw=",
-   "pom": "sha256-uvA25RxRge8Q8wVRXRnfawKWsLcIS0g9I4oImN630i0="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin/2.0.21/gradle85": {
+   "jar": "sha256-nfXH/xOx/GislFDKY8UxEYkdb2R73ewPQ5iz5yJb9tk="
   },
-  "org/jetbrains/kotlin#kotlin-project-model/1.9.24": {
-   "jar": "sha256-Nri/x5EqvuVIWSxcI5keVRQODS17OhqTTdPOj6Q0+N0=",
-   "pom": "sha256-sF4O4QAsGO3t626JrwfjvheFB9sT2hutbs52vmDz7es="
+  "org/jetbrains/kotlin#kotlin-gradle-plugins-bom/2.0.21": {
+   "module": "sha256-8JRUh/5RlZ/fi2oUQXB6Ke1fGsMaIxx/3r4sPd0i/fE=",
+   "pom": "sha256-Z1AT1Mvu4JyIkgriuiRvmfKKeJuHT2NASeAS+j7r9Mg="
   },
-  "org/jetbrains/kotlin#kotlin-sam-with-receiver/1.9.24": {
-   "module": "sha256-8qBhnZRfeYWlBM1xxwH9/Kwu97M8otTDxGyuJl5CTzQ=",
-   "pom": "sha256-fqbN1ffpu5RtdIKwn+vDBmLNmXDG0CbYhA3Nqwy+PY8="
+  "org/jetbrains/kotlin#kotlin-klib-commonizer-api/2.0.21": {
+   "jar": "sha256-R1eJEWW2mPvazo9NpvK8DpiOrvnvNnE1SIZajycGmv0=",
+   "pom": "sha256-Y/6HvSI1sSlAnHIqCbYsIKe3eueQGeIgMSSK9zawPFQ="
   },
-  "org/jetbrains/kotlin#kotlin-sam-with-receiver/1.9.24/gradle82": {
-   "jar": "sha256-RYZmqqT/D73L7l77+enlM2cf6/4UKaxsqNEypmuo8wo="
+  "org/jetbrains/kotlin#kotlin-native-utils/2.0.21": {
+   "jar": "sha256-ResIo5Kfl8SKkpEsliV3nRVAvG8/IS+56UYg0DJrzAA=",
+   "pom": "sha256-ZpB3PnZJ0dD61V0GCaTiHh68mF3Q+iYenG/9OJhnBh0="
   },
-  "org/jetbrains/kotlin#kotlin-scripting-common/1.9.24": {
-   "jar": "sha256-KqeY6XgokBDYByTdGdn+GQtSQkFIEQT89RjAO8OdTks=",
-   "pom": "sha256-S9rpUqslCWFRsfqERCooGupzwW0dTNVdigLDccqJusQ="
+  "org/jetbrains/kotlin#kotlin-sam-with-receiver/2.0.21": {
+   "module": "sha256-kJCVCx7oa4b+KWmV2AKG6opPN5+yshjoVvzt0ErS1Hk=",
+   "pom": "sha256-7lYZBmzLB5zDMy4kcnQ1n9dQXeLVQPuRtyd5ICW2Siw="
   },
-  "org/jetbrains/kotlin#kotlin-scripting-compiler-embeddable/1.9.24": {
-   "jar": "sha256-02gR+1yZeXaEH/PQqxnGt96RkomeQIK6Hz/7oH6UBfQ=",
-   "pom": "sha256-FUgOkd8v/sfFfOHgpfFBBltFIrbbyJsv2yk9xsVwwMU="
+  "org/jetbrains/kotlin#kotlin-sam-with-receiver/2.0.21/gradle85": {
+   "jar": "sha256-HSNuNiIzuaJx5QsiOlDI2+rdA1C2OiRkYIJWhS2jaKM="
   },
-  "org/jetbrains/kotlin#kotlin-scripting-compiler-impl-embeddable/1.9.24": {
-   "jar": "sha256-i/2A2RNqKjJhALC3O/saG7NX7d+uDYEiDkYSa4im7no=",
-   "pom": "sha256-Sg6yUXF8Sih6ZBfp/QRBZ4xJatxnAdhasPFi8W0s+4c="
+  "org/jetbrains/kotlin#kotlin-stdlib/2.0.21": {
+   "jar": "sha256-8xzFPxBafkjAk2g7vVQ3Vh0SM5IFE3dLRwgFZBvtvAk=",
+   "module": "sha256-gf1tGBASSH7jJG7/TiustktYxG5bWqcpcaTd8b0VQe0=",
+   "pom": "sha256-/LraTNLp85ZYKTVw72E3UjMdtp/R2tHKuqYFSEA+F9o="
   },
-  "org/jetbrains/kotlin#kotlin-scripting-jvm/1.9.24": {
-   "jar": "sha256-G9aQBgqUhDl3N0pFds2J10nk7srx+3pYA2/rOuVRxKw=",
-   "pom": "sha256-kkM+M+MLpFvMS/hKxUsX0p8Dlkp2BwYW1sZS3WxhySU="
+  "org/jetbrains/kotlin#kotlin-tooling-core/2.0.21": {
+   "jar": "sha256-W28UhUj+ngdN9R9CJTREM78DdaxbOf/NPXvX1/YC1ik=",
+   "pom": "sha256-MiVe/o/PESl703OozHf4sYXXOYTpGxieeRZlKb36XVo="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib/1.9.24": {
-   "jar": "sha256-hYuQJpbanPWFq52Y/8HCcSJpgoNU3+kQfjcRsISjZGg=",
-   "module": "sha256-8uKmVztbUmXEEtXFgfv46gDGKxC5yS1WdMnpfy8zNbM=",
-   "pom": "sha256-uc6tTCIt7pDHT28BPTFqnlD4EaApMxPDNRrssvfM7V8="
+  "org/jetbrains/kotlin#kotlin-util-io/2.0.21": {
+   "jar": "sha256-Dv7kwg8+f5ErMceWxOR/nRTqaIA+x+1OXU8kJY46ph4=",
+   "pom": "sha256-4gD5F2fbCFJsjZSt3OB7kPNCVBSwTs/XzPjkHJ8QmKA="
   },
-  "org/jetbrains/kotlin#kotlin-tooling-core/1.9.24": {
-   "jar": "sha256-iTjrl+NjINqj5vsqYP0qBbIy/0pVcXPFAZ8EW4gy2fQ=",
-   "pom": "sha256-dbytE+kWgPzwEsjuGqGqxxn1m2IbOUyj/DLGJf+YclY="
+  "org/jetbrains/kotlin#kotlin-util-klib/2.0.21": {
+   "jar": "sha256-oTtziWVUtI5L702KRjDqfpQBSaxMrcysBpFGORRlSeo=",
+   "pom": "sha256-724nWZiUO5b1imSWQIUyDxAxdNYJ7GakqUnmASPHmPU="
   },
-  "org/jetbrains/kotlin#kotlin-util-io/1.9.24": {
-   "jar": "sha256-u0z0H/UG5Q+bLDQiBkmIFupO3f6ImYqQtotDlLT6xfo=",
-   "pom": "sha256-82VnN3kyTzMtOTkMeAd1h4BNEeznKv5K7uMlOtZTPFE="
+  "org/jetbrains/kotlin/android#org.jetbrains.kotlin.android.gradle.plugin/2.1.0": {
+   "pom": "sha256-luAHs+yyLMbZYX5BRIRTn+W3eyjmZZyMkWtP3fiWHO0="
   },
-  "org/jetbrains/kotlin#kotlin-util-klib/1.9.24": {
-   "jar": "sha256-4NqKfwZIV8BIOmVyfRYtPtV84m1+R3ix8ADg0MDck3E=",
-   "pom": "sha256-krQjr9XnKbsRT3G1ip4DhF3+K9pWJFTrvbg8nYOyMHE="
+  "org/jetbrains/kotlin/jvm#org.jetbrains.kotlin.jvm.gradle.plugin/2.1.0": {
+   "pom": "sha256-34Am3KhO2+5YCGMHtyvRy1jMSyMkmJ2DLiIBmX5cX/c="
   },
-  "org/jetbrains/kotlin/android#org.jetbrains.kotlin.android.gradle.plugin/2.0.21": {
-   "pom": "sha256-nYQQN8WWRNxbvoFOeS7Yd060hkbws6d5YE7lwbMH+Wk="
+  "org/jetbrains/kotlin/kapt#org.jetbrains.kotlin.kapt.gradle.plugin/2.1.0": {
+   "pom": "sha256-g0flwQwPgYGD5BnaPpig6DZ5td01jQfQBJX+83f/adE="
   },
-  "org/jetbrains/kotlin/jvm#org.jetbrains.kotlin.jvm.gradle.plugin/2.0.21": {
-   "pom": "sha256-Jk8V5sp1XIU/oPWvEPa9GgHwmLKsDPmOHP05kBF/tjo="
+  "org/jetbrains/kotlin/multiplatform#org.jetbrains.kotlin.multiplatform.gradle.plugin/2.1.0": {
+   "pom": "sha256-0L57WXe+1wMntGAk1AHRXKocqAvxHMPZSuRBWcL8K9M="
   },
-  "org/jetbrains/kotlin/kapt#org.jetbrains.kotlin.kapt.gradle.plugin/2.0.21": {
-   "pom": "sha256-A3jdmghkzs3xepZE4cpNaYzJBjT6z39QT1GiA+UnTSw="
+  "org/jetbrains/kotlin/plugin/compose#org.jetbrains.kotlin.plugin.compose.gradle.plugin/2.1.0": {
+   "pom": "sha256-/nj6Yu+/DInr70uwaVqyGfQdgC6FSq/g/txWGxvEoNc="
   },
-  "org/jetbrains/kotlin/multiplatform#org.jetbrains.kotlin.multiplatform.gradle.plugin/2.0.21": {
-   "pom": "sha256-tnnDkpTLqUUVcGw6nW/EDzGhCq5mqjPysFgNUp5Zx+A="
+  "org/jetbrains/kotlin/plugin/parcelize#org.jetbrains.kotlin.plugin.parcelize.gradle.plugin/2.1.0": {
+   "pom": "sha256-jWOqFUfcT8jVTYFCf821s9LjE55pSrqoplTyk1SJVQY="
   },
-  "org/jetbrains/kotlin/plugin/compose#org.jetbrains.kotlin.plugin.compose.gradle.plugin/2.0.21": {
-   "pom": "sha256-9hnDJ/rpwiSeUZmg9Takn0kRV2ZK+tFjyGOedA8ibUo="
+  "org/jetbrains/kotlin/plugin/serialization#org.jetbrains.kotlin.plugin.serialization.gradle.plugin/2.1.0": {
+   "pom": "sha256-DhNlO2nJN6z/dPLQdvUvCVhVJzp0+5L6H7q/w4rAeKo="
   },
-  "org/jetbrains/kotlin/plugin/parcelize#org.jetbrains.kotlin.plugin.parcelize.gradle.plugin/2.0.21": {
-   "pom": "sha256-RJ1618SBWsfvZKnCwXOrJiAZ8W45q/EPx/wTvyBM82I="
+  "org/jetbrains/kotlinx#kotlinx-coroutines-bom/1.6.4": {
+   "pom": "sha256-qyYUhV+6ZqqKQlFNvj1aiEMV/+HtY/WTLnEKgAYkXOE="
   },
-  "org/jetbrains/kotlin/plugin/serialization#org.jetbrains.kotlin.plugin.serialization.gradle.plugin/2.0.21": {
-   "pom": "sha256-ZqPrh44Nk5i1JY0VveqGR1pdRJ9jthi1rcgMsz0bT5Y="
+  "org/jetbrains/kotlinx#kotlinx-coroutines-core-jvm/1.6.4": {
+   "jar": "sha256-wkyLsnuzIMSpOHFQGn5eDGFgdjiQexl672dVE9TIIL4=",
+   "module": "sha256-DZTIpBSD58Jwfr1pPhsTV6hBUpmM6FVQ67xUykMho6c=",
+   "pom": "sha256-Cdlg+FkikDwuUuEmsX6fpQILQlxGnsYZRLPAGDVUciQ="
   },
-  "org/jetbrains/kotlinx#kotlinx-coroutines-core-jvm/1.5.0": {
-   "jar": "sha256-eNbMcTX4TWkv83Uvz9H6G74JQNffcGUuTx6u7Ax4r7s=",
-   "module": "sha256-yIXdAoEHbFhDgm3jF+PLzcPYhZ2+71OuHPrNG5xg+W4=",
-   "pom": "sha256-U2IuA3eN+EQPwBIgGjW7S9/kAWTv7GErvvze7LL/wqs="
+  "org/jlleitschuh/gradle#ktlint-gradle/12.1.2": {
+   "jar": "sha256-ih3K23CHvkvrFY5M93zE1DAIQ4Ksil2MNwasYgp7Mpw=",
+   "module": "sha256-YHnUzDe0tJ1RnoTYJyN1mAXY2Kj6wdFWYYWuFndzUX4=",
+   "pom": "sha256-XRYcvzzDMQ8Kk1N5bOdEC+1XkCy+zuH5O0DpEeJpCBw="
   },
-  "org/jlleitschuh/gradle#ktlint-gradle/12.1.1": {
-   "jar": "sha256-8xTieukt2hGOTwteufLYZyhu0My3IJCgpTtcnxXAMu8=",
-   "module": "sha256-dIN4aZ1gKNq1XGz35MxmOqmS6d0skMGaOpLauvFwDYo=",
-   "pom": "sha256-i2RN+SraiU+Cc30cgqdgvFPMQ0TnXyHl5JAe8cixB7w="
+  "org/jlleitschuh/gradle/ktlint#org.jlleitschuh.gradle.ktlint.gradle.plugin/12.1.2": {
+   "pom": "sha256-91IKYM+S8i0Cge4aq9qDPX9obowdiAGEEdtgQd1Dmm4="
   },
-  "org/jlleitschuh/gradle/ktlint#org.jlleitschuh.gradle.ktlint.gradle.plugin/12.1.1": {
-   "pom": "sha256-Wpm+4bhKaSWV8t8VG1BVMF7JSpeJWWEve5Sto/sKptg="
+  "org/sonatype/oss#oss-parent/7": {
+   "pom": "sha256-tR+IZ8kranIkmVV/w6H96ne9+e9XRyL+kM5DailVlFQ="
   }
  },
  "https://repo.maven.apache.org/maven2": {
@@ -1432,25 +1547,25 @@
    "jar": "sha256-itPGjp7/+xCsh/+LxYmt9ksEpynFGUwHnv0GQ2B/1yo=",
    "pom": "sha256-Ac0LjPRGoe4kVuyeg8Q11gRH0G6fVJBMTm/sCPfO8qw="
   },
-  "com/github/skydoves#landscapist-android/2.4.1": {
-   "module": "sha256-CTabQKPpIMrvOjGdj/U/X3bifUQHKejj/T6ArRKtbPw=",
-   "pom": "sha256-HDoFMmJl4MMZmvYwaRvY9JsVB7uo1dWcUXdM0zm9r/Q="
+  "com/github/skydoves#landscapist-android/2.4.4": {
+   "module": "sha256-KYr4/qKASck9x7zUbvc+TnQHM9Of5qG0dVa6e8c2XO8=",
+   "pom": "sha256-kIzk22stvOywJjyQkkBnWUQcw8NUCbcVQdkxtk86dBg="
   },
-  "com/github/skydoves#landscapist-glide/2.4.1": {
-   "module": "sha256-8mmntu8gt7n0OqzL7ZuzoTWBf2q1eB3CEGULrtztEso=",
-   "pom": "sha256-TYUKEnhZzXwXlS98Nha2HMgtxSXa8BQClPoXld2KvMA="
+  "com/github/skydoves#landscapist-glide/2.4.4": {
+   "module": "sha256-ZXt0fkn5ONSOgyTWmFhacepsNVDyctJKMt6gB3B2LmA=",
+   "pom": "sha256-E9eK1i5Wb1SU8zW0DY0DttNEMo/3cugJt2QlXwPUpq8="
   },
-  "com/github/skydoves#landscapist-placeholder-android/2.4.1": {
-   "module": "sha256-ycd1URN0vJMSrKqZVwPpq1YTnCTh1f5nas39bbVZpBI=",
-   "pom": "sha256-Ioz9A84Hdk4FgM4aLQa83LGcUwU8g5pHPboF5b49MsI="
+  "com/github/skydoves#landscapist-placeholder-android/2.4.4": {
+   "module": "sha256-tCR4RpbmH2GB7hw/3+GXDjeM0jS7LsLpjHT9fkUyzag=",
+   "pom": "sha256-lfkQw6UuueW90udrftxRpDbBvyqnhiYiH2ZkuXb7Eu0="
   },
-  "com/github/skydoves#landscapist-placeholder/2.4.1": {
-   "module": "sha256-lun5yfhpSIfMLMG79kczkV0U6sIyG0j4/3Y9hZqqaSw=",
-   "pom": "sha256-viPts4vQrpOlnm7gP8hECEj5jreFWQKvs3COoJ+VhOE="
+  "com/github/skydoves#landscapist-placeholder/2.4.4": {
+   "module": "sha256-ZU2RENHuDaZF7tEhyb4Q4NGtPmxIG8YgNOcTKzh1QaY=",
+   "pom": "sha256-Z0cHxr5xMPUtrO0YIt18miaEqcVZt7t4SJJKwENbQn0="
   },
-  "com/github/skydoves#landscapist/2.4.1": {
-   "module": "sha256-uYel+PoSDuDea1Ghy8galJH7VRBtwdgZditT4YAR0hM=",
-   "pom": "sha256-ROr1OImdYtx5/F7iv4U9t3j9SzvKNIvrdoV793cuZsA="
+  "com/github/skydoves#landscapist/2.4.4": {
+   "module": "sha256-Z4tHpqL6dKLrcv4haOKhVvkyjzwwJJIbRut3YotGzxQ=",
+   "pom": "sha256-siaEup8HYGYESUkyQaI84uJRnWgK/9vb1JU0J7mrWi8="
   },
   "com/google/accompanist#accompanist-drawablepainter/0.36.0": {
    "module": "sha256-LR2pP7TwcbJ3xHuLD439Ie53v7BUsWpWeT/xjThB2A8=",
@@ -1512,32 +1627,32 @@
    "jar": "sha256-8d0j+K40qOkTZnI5kerQ1kmdGj6RY85VDCALAtdqhys=",
    "pom": "sha256-JlupWajhPDoGEz8EtTkWnBAY2v/U0z9TxFOrTLOG9XA="
   },
-  "com/google/devtools/ksp#com.google.devtools.ksp.gradle.plugin/2.0.21-1.0.26": {
-   "pom": "sha256-Z2JdXXdbvXnCpO5wWNDyGeskBBs6Dqyl60p6XExoRC4="
+  "com/google/devtools/ksp#com.google.devtools.ksp.gradle.plugin/2.1.0-1.0.29": {
+   "pom": "sha256-BU0VQVgnkIeWCnbSwDxUzpIGoyxkR1bQAcHUSJaVzCc="
   },
   "com/google/devtools/ksp#symbol-processing-api/1.9.23-1.0.19": {
    "jar": "sha256-vuN5tEleLbL6L56WQysQzr9WCo5udUnVen8oIst6Jfw=",
    "module": "sha256-aT0JqlhIGPS2yK2oI6VLDLK8sITgWgX+WqaA9YlD9G4=",
    "pom": "sha256-Oup3dI9mum/DvGrSjD07+lnt9jMyAYlGCrcIWx88KXM="
   },
-  "com/google/devtools/ksp#symbol-processing-api/2.0.21-1.0.26": {
-   "jar": "sha256-BsS8s+tAlT1ENeziIyrWt2CGhjGWhZbOZmz5+AVyml8=",
-   "module": "sha256-ajqhacgqqBf0biw0rQajdVLjehcI8rlzMqiva35bYI0=",
-   "pom": "sha256-MUzVy+PX+Mw/sOa0jfrrnISBf3fYdDMGlyEUhpWHbRY="
+  "com/google/devtools/ksp#symbol-processing-api/2.1.0-1.0.29": {
+   "jar": "sha256-NeEm0K95FkHfvLUQLu03RLwfWzjOcNanBG6PW7prmY0=",
+   "module": "sha256-p+7FcqyS8KYHpU9uvO11p8bfI0gXUXChK2UkF6xriWA=",
+   "pom": "sha256-4XP9hfhOAeTJ/bAVN23RCwYIocT8B5i4ff4skUzcTBM="
   },
-  "com/google/devtools/ksp#symbol-processing-common-deps/2.0.21-1.0.26": {
-   "jar": "sha256-9U3futWSOlb8pZ8s/8/6SWFIizOWmTXCXpSS9N51TOQ=",
-   "module": "sha256-mDHtWjLSJCMF9GCKM3RLOJierSpbAUpEQCDbCuMvSh8=",
-   "pom": "sha256-tZqVRlTVsPdKwO33x499WS/c4kUguOIOocUGtkFgS3A="
+  "com/google/devtools/ksp#symbol-processing-common-deps/2.1.0-1.0.29": {
+   "jar": "sha256-p0/w6SL7pbJ8185JAlyepNc/gk0qOsDCaXs5vBLam5I=",
+   "module": "sha256-Z0Cl72/Gvh7qhZvME+/pdWW1CbfVZ3u3ZATSiydVrzA=",
+   "pom": "sha256-VzlhpHL9uyGlcI0Lz5YWnC6+d5HR5L220qZcc03DzcQ="
   },
-  "com/google/devtools/ksp#symbol-processing-gradle-plugin/2.0.21-1.0.26": {
-   "jar": "sha256-wB+hdK5CikTHfFQ6sP5qytZj8uyvmon/BT8gmfQ8804=",
-   "module": "sha256-gLkXElrOkTMqyrUxTqXHYs8TC/TGS6QTUfqHY1FlfHA=",
-   "pom": "sha256-opW31fnR1sMOuItUi6fQE2PtsP++YeNHVDIIN95ryM4="
+  "com/google/devtools/ksp#symbol-processing-gradle-plugin/2.1.0-1.0.29": {
+   "jar": "sha256-1o1ambzidbr66xCESLmtRzsbBiVksR8a1lvQtbOUK5I=",
+   "module": "sha256-9G+kM1qPesPDUdjij5PNIlMHE3i4G63ja7oRNCX/P0c=",
+   "pom": "sha256-eOxiWrB3JE4sXUgp9VdOXGAXeplIMTkk9NVjUYFNsec="
   },
-  "com/google/devtools/ksp#symbol-processing/2.0.21-1.0.26": {
-   "jar": "sha256-Wo4TWFWSMrLNcFdf7QnSHRUQ3uQuJ27qUZNqR2mWNnU=",
-   "pom": "sha256-JU/hkxHS2kHNBwgHfCVfQgXsD8ZKHAfuE7Cxr7i0TYo="
+  "com/google/devtools/ksp#symbol-processing/2.1.0-1.0.29": {
+   "jar": "sha256-cVCpzPTm1ydoAjZL411qKcKrusZHfnmuGe8OW2Go0no=",
+   "pom": "sha256-UNCo98Jnr+zMasQAgKNPFRt4i5FFAwKtLDcAOPMO9oY="
   },
   "com/google/errorprone#error_prone_annotations/2.11.0": {
    "pom": "sha256-AmHKAfLS6awq4uznXULFYyOzhfspS2vJQ/Yu9Okt3wg="
@@ -1638,61 +1753,61 @@
    "jar": "sha256-dXv+kGGTuLZR553CbNZ9a1XQdwos37A4FZFQT3edSnY=",
    "pom": "sha256-eEY5mzXHzWQqmzoADD4tYtBOs3pFR7aTPMixi8wvCGs="
   },
-  "com/halilibo/compose-richtext#richtext-commonmark-android/1.0.0-alpha01": {
-   "module": "sha256-Gz/40aDqI+oTHBTb4TIyNwH9uW5bLgFaKj6fXXw/FxE=",
-   "pom": "sha256-taSBv1BRkD9/7JH20X1FeJqXDPFok3znps2VA7VEjwQ="
+  "com/halilibo/compose-richtext#richtext-commonmark-android/1.0.0-alpha02": {
+   "module": "sha256-oiu6m2uxPHjO6ZuL1sJl5tg+IrLgiqWI8Phkt0yjPsI=",
+   "pom": "sha256-RhHN9E6f67zEL8SDMk/XSD/+peSsie4yJUhLxCrxEMw="
   },
-  "com/halilibo/compose-richtext#richtext-commonmark-jvm/1.0.0-alpha01": {
-   "jar": "sha256-ISshyWrmBibmuDV3M2EZhL4swvLGgV/G4g200c2Z8C8=",
-   "module": "sha256-HZbryLTr7x+guSW2qpy0cvWwXkkP+XJyg5kbYVD/lck=",
-   "pom": "sha256-JBRQLl0Oz9x4PAK0/+cLA3HGQTcbc5J0yVjVn3KVVCo="
+  "com/halilibo/compose-richtext#richtext-commonmark-jvm/1.0.0-alpha02": {
+   "jar": "sha256-s7+Tg8pkKBZDGqpnqzOD6mf1QT+o2R4TeCyT1J1bO5k=",
+   "module": "sha256-G0gtDONMIMA9CJySPkTv/X5CbzZ2dIbF347Ue29pcSw=",
+   "pom": "sha256-Lpb2PwrMAj+VyBmyx9h1Xi1+sRx6TziCZJEqe3x8vSU="
   },
-  "com/halilibo/compose-richtext#richtext-commonmark/1.0.0-alpha01": {
+  "com/halilibo/compose-richtext#richtext-commonmark/1.0.0-alpha02": {
    "jar": "sha256-0wgWu6ON0smuew9D8V5oPM/xjhk3/TAbSKXs2g58Nes=",
-   "module": "sha256-iiTomVpG+0QmCFmiaCLG2ReoCrqo0LaCIxCLH6D63VY=",
-   "pom": "sha256-hfQzAGusE9wj0ZAjVFjABVfRXOxhotXaOJIHdkrYOJA="
+   "module": "sha256-Uw3ImTr2TM4yQoKGdobr1qoSxrWwytMtXIGQ7QH0hfw=",
+   "pom": "sha256-zzHHeabyGDifNPG5gGbin2J5zp9ar+6x5qfxIXdDEKA="
   },
-  "com/halilibo/compose-richtext#richtext-markdown-android/1.0.0-alpha01": {
-   "module": "sha256-AiWRCez1tsCDZJVYNvWEPM99Blrn6ors4hXTssFqS/c=",
-   "pom": "sha256-t5+LltuS9XxaHJTPw2G5e2J4ye6z/LJlNPiMyH12PPc="
+  "com/halilibo/compose-richtext#richtext-markdown-android/1.0.0-alpha02": {
+   "module": "sha256-7NLPAnt/40NJC7LXZGeLzs+nkEnBN7buXXH5TEqguDs=",
+   "pom": "sha256-xaSwRyFO5ZZTzNOJCzmHz99HQOgFDu+h7PSMRo5ErWA="
   },
-  "com/halilibo/compose-richtext#richtext-markdown-jvm/1.0.0-alpha01": {
-   "jar": "sha256-AQ07l5xkinOhJ4Dbp9qDIRIP/iqBhGCryV8/Hwgd5Y0=",
-   "module": "sha256-tjyzuXNBd2WTDc8A7WrKSnH21uzx2NssF/ZjM0qHm9o=",
-   "pom": "sha256-db3v6v2FMI9kHg0MDaH5GgJFBe0AuguX7DCKx9aPxKQ="
+  "com/halilibo/compose-richtext#richtext-markdown-jvm/1.0.0-alpha02": {
+   "jar": "sha256-Szxi1fhMNPakGUwze9qb8UdhOlZJHxFf6inFxnQSTSI=",
+   "module": "sha256-3u6k2fpnqeG2CGdZ8w4XKp4uImXcYlaYpQHRR/F+7c8=",
+   "pom": "sha256-+HdRF1bYhEny+6jB7AhAOEQ+JNFEMczdQvPI/VMFL+k="
   },
-  "com/halilibo/compose-richtext#richtext-markdown/1.0.0-alpha01": {
+  "com/halilibo/compose-richtext#richtext-markdown/1.0.0-alpha02": {
    "jar": "sha256-tfFk9bx+pZkOGTtUWpIcx2W/Ayb1Nuk+KK8h1LrdUu4=",
-   "module": "sha256-XmSCr4g1at5ydkb/AWJckC1N4ge5Cj07A8GSdfljwdw=",
-   "pom": "sha256-VNu5+xoVDLssr++NDsFHy5vhVYTiKX2QWfPD+p4Nrfc="
+   "module": "sha256-4uwgUC8HZ8mFUswZssCIhsLlBA9xeL9fS759l0vaqBQ=",
+   "pom": "sha256-LV/NjWB2S90D6kiNslIjvYjd9rB7J1a8x/ZDgrrmAjw="
   },
-  "com/halilibo/compose-richtext#richtext-ui-android/1.0.0-alpha01": {
-   "module": "sha256-of7/A9P5GbdERjkWc0irzTB7vTppL2//n6I5f+YTkY0=",
-   "pom": "sha256-fSEtTydRwtMtjtPLlE7hxvnnnqsomplQ/FR4CnJI+0E="
+  "com/halilibo/compose-richtext#richtext-ui-android/1.0.0-alpha02": {
+   "module": "sha256-9BMyOwKzVUWutBXeW/uygpfufcoznrf5xpY6Wo4KUN4=",
+   "pom": "sha256-sA81m029iQSqfY3km4OlBz4f27pZu8I8HjaFauachJ8="
   },
-  "com/halilibo/compose-richtext#richtext-ui-jvm/1.0.0-alpha01": {
-   "jar": "sha256-b9lKb6J5A+8Wap/44ySvFJlUK/nvI0OmwHugL4lZEMA=",
-   "module": "sha256-+EOJoV7Gn54jwRMPQVPJrnoD3To6v7jtdkdfZm8pJac=",
-   "pom": "sha256-3ybQM+yI5JEZY6CPr9ClZ3Z7FsMmPZjpKmVtUf+dNcM="
+  "com/halilibo/compose-richtext#richtext-ui-jvm/1.0.0-alpha02": {
+   "jar": "sha256-UFGLCGzyAbFG8h0DkxfaMX/iCa28E6o6PVZINbn1i/A=",
+   "module": "sha256-m8Dsfsa2lmyLC4+WNw7VyFDpvyGUsF1IzLy0jw82pqU=",
+   "pom": "sha256-ARHyYBFgULapd46DRitbhra2VTxUP4Qwr5gdNyWg0PQ="
   },
-  "com/halilibo/compose-richtext#richtext-ui-material3-android/1.0.0-alpha01": {
-   "module": "sha256-yjElXDXB37dPo82QxLvQ75jkPfmdGp8H1araPfme7SI=",
-   "pom": "sha256-uz2sXdNN895M6EnD1wPeX7kVNvy+LspRaKXBML/8Ps4="
+  "com/halilibo/compose-richtext#richtext-ui-material3-android/1.0.0-alpha02": {
+   "module": "sha256-uGKdWg/IzuQzO6IuNcEC9ALnpLsl/CNUY9Q8ciyi0iE=",
+   "pom": "sha256-ryOOGBwqlGMtO4U5o491nLfdR1aPVY+XB9aAgbxpl0U="
   },
-  "com/halilibo/compose-richtext#richtext-ui-material3-jvm/1.0.0-alpha01": {
-   "jar": "sha256-EGlAgFW+84OwSK8cAgnqeJ2dPMpzpxbAICf+PHMIx4M=",
-   "module": "sha256-ncQ/1IPyAnIgN6NRKvysLsyX3K5YBoKTjjU/O5ETgN8=",
-   "pom": "sha256-pIpaonpJK+9jPw98Wx+wm0b24OFu9HSGP/kxPFNctl8="
+  "com/halilibo/compose-richtext#richtext-ui-material3-jvm/1.0.0-alpha02": {
+   "jar": "sha256-ORdIoZea5k04/lC35mSLs2pki9oYD3VhwO0owNMcMgI=",
+   "module": "sha256-OB8qoa5LfeN0imFbf+tmbIEx9rzOeMpwiAZTvmoMA8M=",
+   "pom": "sha256-iDbjqPq89AKL8PyTvA5qkJGpuG4f+NGFmW3evDggsFw="
   },
-  "com/halilibo/compose-richtext#richtext-ui-material3/1.0.0-alpha01": {
+  "com/halilibo/compose-richtext#richtext-ui-material3/1.0.0-alpha02": {
    "jar": "sha256-tfFk9bx+pZkOGTtUWpIcx2W/Ayb1Nuk+KK8h1LrdUu4=",
-   "module": "sha256-e+BqbRG2+oFHVtx8tFRP9yjDbfMN4F3yKzo7fwCdA0g=",
-   "pom": "sha256-ahLijDClqCsfrMl0WhbpsEZDUYtQON6O9qFuqueXzBo="
+   "module": "sha256-2578ngoyEugCIv0BEF94VuvPuHnetu/jH4VCPGpLLfI=",
+   "pom": "sha256-VwE4KsqkYLWU7aqQxKuLNmbKTPx+M5kMWaCzW8KPwvE="
   },
-  "com/halilibo/compose-richtext#richtext-ui/1.0.0-alpha01": {
+  "com/halilibo/compose-richtext#richtext-ui/1.0.0-alpha02": {
    "jar": "sha256-scP6pxFYNbMhVhouO7dW5Og8KRqhY6PzCBDzKX9foE8=",
-   "module": "sha256-1H3HXhNmQKa2l/p+n8qazpyeWOxbRqvUe/2ImB0Zk+0=",
-   "pom": "sha256-vpZ4v6ZkrSsgFKn9OrpG5lxuut79UD3mF9erbCmIppo="
+   "module": "sha256-BxO3a55WbwkmEQplNsa3uUJ+8zMrKcsirNPBCa3Mzk4=",
+   "pom": "sha256-32eP7bOfbCMto6dOQUa1VE036jXSOLGyMUgr7NYSCng="
   },
   "com/mayakapps/compose#window-styler-jvm/0.3.2": {
    "jar": "sha256-CgZ+ViJliFOLyJSkiRMCbsy1/M5w9w2z7bG57uIU9DU=",
@@ -1703,13 +1818,13 @@
    "module": "sha256-X8dNSe1IImBLtiMbgqZoSnycSi5TAsB5SFbcnqL/4PA=",
    "pom": "sha256-WjUR8QbYW0UjQSY4346LURnS6EQCbRG1hzpqlenq8xA="
   },
-  "com/microsoft/signalr#signalr/8.0.10": {
-   "jar": "sha256-mI7x2yzYbu4935tvt6Tj2PH0e6K+lKOYIzteCTpjuF8=",
-   "pom": "sha256-C+qG0/ymoU3odX9NWp6CVTOj4J+pxATItLJ866v8aKA="
+  "com/microsoft/signalr#signalr/8.0.11": {
+   "jar": "sha256-4RPS8VYoSyUXFXahLk26bj6Zh0/a4mX6v8OWCAnwtIc=",
+   "pom": "sha256-/QlmkJvO2DNu5kCZJB+Uf/rhsqKchlfTGFOZa9ARITQ="
   },
-  "com/microsoft/signalr/messagepack#signalr-messagepack/8.0.10": {
-   "jar": "sha256-n+Snsmlp783g7D9Pr6WsNzNrYUl8e/zMqebbnhUHV50=",
-   "pom": "sha256-dRkpAi42IS1Ys6CcI7MND69ltlElqUxOz9Sgw0R8q4E="
+  "com/microsoft/signalr/messagepack#signalr-messagepack/8.0.11": {
+   "jar": "sha256-zV0AHyUrj6UG7bz8rgUvL5aSnFt7GoCiYUSR0waxLM8=",
+   "pom": "sha256-IXOQUasONK1HtWtaEKJfFa2Bib8Y4S2Tefr1LC3C4vI="
   },
   "com/nulab-inc#zxcvbn/1.9.0": {
    "jar": "sha256-OO+uurCRROsfTUyf9lDnnfh1qNbEU5wQWweaYGu32zQ=",
@@ -1949,9 +2064,9 @@
    "module": "sha256-AuZVeA7V4tOAb5cz0BHSdjJHmq0U0qSgJdcYLS8JrCQ=",
    "pom": "sha256-61dZeDglVL0/dAt53+6c+Af9Oz1dxCG4xzAWtRQazSw="
   },
-  "io/github/willena#sqlite-jdbc/3.46.1.0": {
-   "jar": "sha256-oojwlr+DohlexNkAxIvfyUU6xrZZbS3UWlyzX+XNuYM=",
-   "pom": "sha256-MyClzb0pcwelSTAkbyU4HYhA7EyHStleKYAxx1sIv3M="
+  "io/github/willena#sqlite-jdbc/3.47.2.0": {
+   "jar": "sha256-ilHT+ZIA0yvvUTVdouRJB4x9zWXezrHMidpuyyqLTbA=",
+   "pom": "sha256-LZnlbzUzLfMQefultxVgfJr1LUMJ8W38LZlUkEa3J3c="
   },
   "io/grpc#grpc-api/1.57.0": {
    "jar": "sha256-jSw4Qpn4Tuiqf2cPAOfLJrh+IxzzCRR0MHsyt2kQ9xw=",
@@ -1990,68 +2105,68 @@
    "module": "sha256-iudmnpXhbVcoZ74lGx6jkWg3X//6ksd/ETjRSk80GgY=",
    "pom": "sha256-SzlUFp02r11bGgxSfgytL026K1PGyFdvRsZkTG6GZoo="
   },
-  "io/ktor#ktor-client-content-negotiation-jvm/3.0.0": {
-   "jar": "sha256-m9WHswowDLaO9d47j9P9bqqm3HQ9jAeQjRt7WJceW10=",
-   "module": "sha256-07tySO95a59///X7utw4OyLzbd2DygXQ3M4FFTWbleI=",
-   "pom": "sha256-fa9qTK+Ho2lVVzlB4+4HuHKFpXPLBjMoXnxKTOa0ib0="
+  "io/ktor#ktor-client-content-negotiation-jvm/3.0.3": {
+   "jar": "sha256-aDgpNjNFq7WeIPat+zMj1quxALpNRsEAAvoMG60UlTI=",
+   "module": "sha256-rDy3We668Sbg7GQ0roWdraA75HRrMZyA9c+SuO99Q+g=",
+   "pom": "sha256-zklXo7R70h+ZMV8gObY+EvH6prLg0OqxaBT0QndLjX0="
   },
-  "io/ktor#ktor-client-content-negotiation/3.0.0": {
-   "jar": "sha256-9OSVojUAqGywmqk37Jc1I/0dP8pazVarSIkSbwyE52U=",
-   "module": "sha256-1HEXV3yDW0vWu09WiAEO1whHuwVdcaOPyYwBGreoT8M=",
-   "pom": "sha256-daODY/EQym4aPbMclIxY/wCt8ZmA2AmLDvfqVLL4v8c="
+  "io/ktor#ktor-client-content-negotiation/3.0.3": {
+   "jar": "sha256-tf0o5iw51qB4Y/amkLk1yQc/BPBXOCMacir50TBQnQY=",
+   "module": "sha256-O06FUfzviypHULgra58ADv9XY/akktPteVqFjSn7Zxg=",
+   "pom": "sha256-L3mineB78DJCmODDH5HCfdFHKbpuPJI4vxbw+dGnyNU="
   },
-  "io/ktor#ktor-client-core-jvm/3.0.0": {
-   "jar": "sha256-QNLQ70M+/dc6f3lVP1INp9eg6u5Ss6mla6DnDQyplhM=",
-   "module": "sha256-DkDPlWGCAsCVe5ESvcCj7ViMqZeSr3+Q1dpUEOVKUL8=",
-   "pom": "sha256-jYcwy42ptl7pZ26tKS8gZwnSOhLKBLZl8ptQRcNaiJ4="
+  "io/ktor#ktor-client-core-jvm/3.0.3": {
+   "jar": "sha256-49F00WVIAjgFBBsppC+xNb/jGCU007+fg51YITN/jWk=",
+   "module": "sha256-3sxfruNVHBOTGs+UZAEoQG3aCOdeS9kQpVJPy7zmRcY=",
+   "pom": "sha256-VgcmMBkZXnsr3L5IXN+6Q0TQ2re+BuiDU0Q6kMtVuQE="
   },
-  "io/ktor#ktor-client-core/3.0.0": {
-   "jar": "sha256-ju597n1o1mxjmmW6cqeQHwa5PDaB7+fkZcMzYP/dr9o=",
-   "module": "sha256-J5RlKvbMd7eog3ypfs6URW18KdutmaFS43z1QibT8Io=",
-   "pom": "sha256-un9vXGzVyAMMxRNmp4m52IiIxneZhJ6wqboVvFHYljY="
+  "io/ktor#ktor-client-core/3.0.3": {
+   "jar": "sha256-1eWGy1qSYIx8Eu5h9Q2QNYtZtSTWuiXOE9LuJqX87/g=",
+   "module": "sha256-xct1TTMOkdHNf3fMCCBeeT57xmmpyuGHqiEPs+dc2as=",
+   "pom": "sha256-6f576kgFKdQhOWzkAMDGhPHLZDpd2O9w40xrOSPU0WA="
   },
   "io/ktor#ktor-client-darwin/3.0.0": {
    "module": "sha256-GXxqh0vyPTsH5HPIUnpG34WtfbRwQ6XC4uBga1rsJ3c=",
    "pom": "sha256-5vYXKJXZezPLdShe5XWT7Jf3CMEptt0XSlEl0MAg6bM="
   },
-  "io/ktor#ktor-client-logging-jvm/3.0.0": {
-   "jar": "sha256-VPWVvr26mEql1nZr/k2ZlLErMOLu+gMd0ZzF0+cASgk=",
-   "module": "sha256-BG20wfsZIQVklg9QhnAW2+9KpjXbvEp9Y1XEQtgZ5r4=",
-   "pom": "sha256-bfYvdXx5aBJP2B737DJs8i2xfbMIbxfp9qEACBn8Fn8="
-  },
-  "io/ktor#ktor-client-logging/3.0.0": {
-   "jar": "sha256-mHGJZAhCeexxqus3CN4eJKA33wamhBHIvjT2LBgQNMw=",
-   "module": "sha256-ldf3dcH61Ixik2hxBWXeb1gf257VUT7QvdzTxTagLvE=",
-   "pom": "sha256-uX8Y+QLz7wPBRngBvPYPTbeOw7vM/FWLNJSOR16A6Gs="
-  },
-  "io/ktor#ktor-client-okhttp-jvm/3.0.0": {
-   "jar": "sha256-p9mmD55TfEseB73ca/N7D+bSXFiNmT+DE2eHsevH5SY=",
-   "module": "sha256-tfBQk+8L6NeGdHdEtW059dJyhfG54umsf+32GBAXrfA=",
-   "pom": "sha256-b3jxdL69Mwc2L7OXgQjvZhIU6dqIjqvkTrJxewLevIc="
-  },
-  "io/ktor#ktor-client-okhttp/3.0.0": {
-   "module": "sha256-mnEmHQPWnGpy0G7rE8CFfxxjX5zEZkYE4dBa1VFJtl0=",
-   "pom": "sha256-4Un/ScN05PknjuBYCQ235TK6LoFPjHwILD14HRMfS1A="
-  },
-  "io/ktor#ktor-client-websockets-jvm/3.0.0": {
-   "jar": "sha256-b6MvwTEvhkbtaoRXSNk2nvC/xOuKz/LxLHOFmFJ/g/8=",
-   "module": "sha256-vTOmfaXJez0PEd5S8bXiTWc1VTAibWp7Qc0LslIHZUI=",
-   "pom": "sha256-vECMavY453lRRmLluc/uzXiJvnUN9yhlgnYlyTfUbpw="
-  },
-  "io/ktor#ktor-client-websockets/3.0.0": {
-   "jar": "sha256-bHJ51BRecggrWv5RsTn4KhIy0Z0y71tjU26cokrHfwg=",
-   "module": "sha256-WYHr66PadulBfFn1s5H+B1WRzJHdWnHKy5Jf8Pv0s08=",
-   "pom": "sha256-q0VIACgLhfvUBfvS8V5MW1Lbyvn1J75E7Acw9+/i6vA="
-  },
-  "io/ktor#ktor-events-jvm/3.0.0": {
-   "jar": "sha256-hYuNvw+oTgKBYMw1jYgAKeImhgqWUdE1I95DaGn1qAQ=",
-   "module": "sha256-MrOYUrHaB8Ok/JO52KygXs/M1JdDIIsMxN8Zo9BdKw0=",
-   "pom": "sha256-pvL+a0iw1GRaHneE7ksqXYhRzhANxmiPXBnd+dRPLUA="
-  },
-  "io/ktor#ktor-events/3.0.0": {
-   "jar": "sha256-9ZTNha1EJSlDiwtnUxk/nQcddWC+0Jh/RI/N1eKFUBM=",
-   "module": "sha256-f6YQu/QOHvwO0R7EfBuHmxtfoj+BGuo3SPBn12I4d5A=",
-   "pom": "sha256-2HDxlAmG2penAr/ssP/r0mn+Gh+dmlVtwZRsNu0zzEQ="
+  "io/ktor#ktor-client-logging-jvm/3.0.3": {
+   "jar": "sha256-R2H16prp1IOdNgmKh0dhmqpIY1wcpmFqrcYvGGWzXZc=",
+   "module": "sha256-g7e0XlhSSinSqUpJ7NFRTygTGKUP3ORKPNGD6cXIIYM=",
+   "pom": "sha256-KtX0HMIZOeZRkbih4ToA4CqWBIfPgz9XM8Sc7m95rEY="
+  },
+  "io/ktor#ktor-client-logging/3.0.3": {
+   "jar": "sha256-Qjby6gdng1xm1Wsr1w/gQYRr7U3LYv7xokT5O5Fr3tI=",
+   "module": "sha256-n5sz7/EyVnKVMCgT0YFbIn8sexc13FiKKL6W5AiccbM=",
+   "pom": "sha256-Mp8+BZnDBfeXSghqg5EzH0X228ybCmrB6Pph02Sz82I="
+  },
+  "io/ktor#ktor-client-okhttp-jvm/3.0.3": {
+   "jar": "sha256-xJeTGhzEGS5Z0+KMObq0qCGgLaCFa3GiAUqBS7ZFh7s=",
+   "module": "sha256-DpTIa+mzA6BtPOfXSVpJaWMKLozomdrxgPsYj5Hs1rU=",
+   "pom": "sha256-xek3sLqW02ihQvJkQF3TnJSzM/PWUv9J4aZLXbmcUoY="
+  },
+  "io/ktor#ktor-client-okhttp/3.0.3": {
+   "module": "sha256-9fHFhEI9HnODrdpaynk63vSVMEBUty3UZAHzsi3DrVY=",
+   "pom": "sha256-Rc6DKu+ErLWCjooyjQgE5SKK2t0VR8znui2YZA0m9FM="
+  },
+  "io/ktor#ktor-client-websockets-jvm/3.0.3": {
+   "jar": "sha256-NMXDA+w92+udxFJYITbFWBlZf8S4D4lVnWUQyQsoaE0=",
+   "module": "sha256-DAjZJFD62+kIzB6z/SSdBt2KTN/Hz9M8uQq3HBsXAqg=",
+   "pom": "sha256-NhOfIiFS62v2jMumGl3xtrbbP+qOPjFGf5FWT3X8Zyk="
+  },
+  "io/ktor#ktor-client-websockets/3.0.3": {
+   "jar": "sha256-IgWqCSKnh/+7yQFLN31HxMzQNELKWOATB1tclloQNBQ=",
+   "module": "sha256-cWZ3z+Zt5OnlZnbhHi0RrVwzCZjeOSwTSZhN4q0Le48=",
+   "pom": "sha256-ce/3eXnBMNnpsu9yjK9DqucmpWfriNDmZtyluI1gTM4="
+  },
+  "io/ktor#ktor-events-jvm/3.0.3": {
+   "jar": "sha256-MX7nretD4Zdxelq2H6PYdhUUgFygvP9J3gKcTW8rPfI=",
+   "module": "sha256-RVzDSuuuDdSNjWBrDTj2WZFWpnkJTgGMG67D9B8Kzqw=",
+   "pom": "sha256-Y2KIIkC853sxXrLl2SXFvw4zN1ewUW1ninG5mtkZnpo="
+  },
+  "io/ktor#ktor-events/3.0.3": {
+   "jar": "sha256-CQvgXMGJhYpxpf+T7CnpRXabfnlh7aWFd8Ez5izR5Y0=",
+   "module": "sha256-VNDDpnBZJuZf8ff4JLy/ef1V3v4wiHIIIkvuEsDCEgI=",
+   "pom": "sha256-Si3R81AzjnXj0aubHjrXSqcwOiXFuQIVyi4VPIzXvP4="
   },
   "io/ktor#ktor-http-cio-jvm/3.0.0": {
    "jar": "sha256-uMqpcgttvrmKEuPXZlLZePe9237p0QO4xHJ+SK2t+Ew=",
@@ -2062,25 +2177,25 @@
    "module": "sha256-BryhzL2ZnhkXL9sMP9fFchEO2Zb2er/p77yKCqOjX4k=",
    "pom": "sha256-rQVo9KYQTK3KH7vr8bytRxo5cPCCMfE5Lv3WhMZeMKI="
   },
-  "io/ktor#ktor-http-jvm/3.0.0": {
-   "jar": "sha256-5YLda+2FFQWMn2obwwfIkawnkL0teyzJ7uwBbOUiru0=",
-   "module": "sha256-4gQAv16GCdB4DmNqz41jTEbprpYcDcYQaf9ednDfzJI=",
-   "pom": "sha256-66HWXy8EQXLl17IU9TKqngBZH9IEbddnqwwCX36quME="
+  "io/ktor#ktor-http-jvm/3.0.3": {
+   "jar": "sha256-Dk44tfcJjyafOZYs1480eQJ2N/OXAXZ5ikG+gr1G0so=",
+   "module": "sha256-iy4aRxXd638a38oLsnpm5LV/C6X9vbxv9j5A15go+VQ=",
+   "pom": "sha256-09Fdt7hPKCZG/KCs9jyaw7GBG8FnICgA8uTGuDTh8a0="
   },
-  "io/ktor#ktor-http/3.0.0": {
-   "jar": "sha256-CEl/mOtpUABmJ4T12qd2FOw+ZsoemAM5zLPYri5Hr1c=",
-   "module": "sha256-lM74twGDwzx0gSwe4aD8lnlUAj7VzCIeZaW42UkqmXA=",
-   "pom": "sha256-jlUcXPg38AJy34ylxQOfRDIeoIO+8rLP73qofrqNVaw="
+  "io/ktor#ktor-http/3.0.3": {
+   "jar": "sha256-S1Z8m9Q2IBrzuj5YolrDfmWunrzcEbjM0PXHRPJynUs=",
+   "module": "sha256-YVYfRIs/lrxSze7ctVXlZoXH6PM/vq25UXlMViX2p6U=",
+   "pom": "sha256-xNW5v7pXAsJ61x4/noI9Em6ltL/8m6/7ldFuzXELwuw="
   },
-  "io/ktor#ktor-io-jvm/3.0.0": {
-   "jar": "sha256-ustZQyg85u0gFCYJeUXppbVqyV94O6abqFRWT3POT70=",
-   "module": "sha256-C868aTrqNg4R36xXe+9d4qo8QhBcCHPUPMj/sTzvRoM=",
-   "pom": "sha256-6uEaluV4CT87forg1wW3Xx11llzvt3Xq8SNz+O/zDjU="
+  "io/ktor#ktor-io-jvm/3.0.3": {
+   "jar": "sha256-WH9qpKItr0hOu4TuVRPxuJjg/u6scUvS/g3SIy9XreU=",
+   "module": "sha256-q13x+WpG8rNi1N/sYLfWSXJn1eAPIRDEfymJWQQuGTE=",
+   "pom": "sha256-LdELpc2HJyPtDLRNtSlYzAEOUoATTPv7CezOLfYm+lw="
   },
-  "io/ktor#ktor-io/3.0.0": {
-   "jar": "sha256-CZDBLe1OL74D6pFX4X0hoNH0IXtdjKlqV8r0NY00Mhg=",
-   "module": "sha256-9ZwwqS0Pw6mfz+Iho1F78enmaHznA8neNopHZmyBy8U=",
-   "pom": "sha256-Z49tKZWdnC2PV78B76DN0wNBhlxiC3eGpw9EaHhvtb8="
+  "io/ktor#ktor-io/3.0.3": {
+   "jar": "sha256-MMrdHTfIdwcEq8dQ5upou6Q+Q+4F8GhyuszXqnSgTGA=",
+   "module": "sha256-w1bCUQ6Bkv7sGDlnoxWziAYt8ILiJ7Zr2aow0GKOuBs=",
+   "pom": "sha256-LiSeGI8KVudkhIJPpyDeKM44yevN6UXB6k0MNdu1RGo="
   },
   "io/ktor#ktor-network-jvm/3.0.0": {
    "jar": "sha256-aKbOFcq9o5XK+Nq1X6+NfcnjH3BshrLOkMz+dHSIwwU=",
@@ -2100,65 +2215,65 @@
    "module": "sha256-3EgpWzP2klWeajqD3fBLMXBIVt7y86oaF4x7qyKM4qQ=",
    "pom": "sha256-A8TtZp2CmBY+KwEWDTKyqtNMpMtY40U8UYP6xzjY2NE="
   },
-  "io/ktor#ktor-serialization-jvm/3.0.0": {
-   "jar": "sha256-tphacvF9XmNyJga+0q4+7V8qG2guBQ00s/RiOJ1BZMU=",
-   "module": "sha256-WxJ3pA51L/9d16G0KUIX5yA05F0DkLvYDVXSwOzeduI=",
-   "pom": "sha256-dbdCQwGmzkLBWMaLHdk1WFR5kPgldH2k++lrx/jb7rY="
-  },
-  "io/ktor#ktor-serialization-kotlinx-jvm/3.0.0": {
-   "jar": "sha256-Y/3fsW8jhfou66QDYK36mZORJmfjNbBUbizE3g/WamQ=",
-   "module": "sha256-pNrlPxx/8Gok5UuUZh8MSsuG6p2okwAAW1kzbcBnbXc=",
-   "pom": "sha256-Cn/umjR5S15uoqzhlA97DP+2eYKJhtzQEInaoLzFgmw="
-  },
-  "io/ktor#ktor-serialization-kotlinx/3.0.0": {
-   "jar": "sha256-AWgIAmI0ygHr3iE67Uc/T8+4VA3xLkPvqd9NjB2HBtc=",
-   "module": "sha256-2n1xFSKjIhKqqzrFXOi+g272X+fBxaibqH0DbTOsUEg=",
-   "pom": "sha256-hrIYOupbviqDE5LlbUGlsNlnzL/pUs1rydbtBTYJw/g="
-  },
-  "io/ktor#ktor-serialization/3.0.0": {
-   "jar": "sha256-sgYtSF4XAhkeDpzlck6xSIxujiT3pzHd/GVp18XNFtc=",
-   "module": "sha256-6Hm2OkUpK6vY+9Vq/apM0tRcgl9UDUCbV1qtMreBzgU=",
-   "pom": "sha256-GCmTn7aFj24LQt0gXZm6Rbs0WQXtGX9nZsNKxRXzHHw="
-  },
-  "io/ktor#ktor-sse-jvm/3.0.0": {
-   "jar": "sha256-2JiNEV264UTuMIXtHBdKj9liZbxgM08oe6T1MvsGEk4=",
-   "module": "sha256-8jNJUX6IfymWJgNyBJg++6eqZV76pBSoeI0GxaCiflg=",
-   "pom": "sha256-Pf5Qu4jMkmzPn4pQouE0/ZzLPrN7W8pXW54OH0T4hu8="
-  },
-  "io/ktor#ktor-sse/3.0.0": {
-   "jar": "sha256-CkMI+fHIHh4OBspttiiNLerdin6lbj0ecsGurdY8FE8=",
-   "module": "sha256-JuiqoUnE62CLupjnCtcASvcN+DTD+BhRxeSOpA6ocX4=",
-   "pom": "sha256-J62e0p1svkljhSjK59ygtKmhdrhhdFBSSw+KIG6OoSo="
-  },
-  "io/ktor#ktor-utils-jvm/3.0.0": {
-   "jar": "sha256-lDZE3TKFJchGh7zbQjblTTN9Gh0MQShovw7dU6XwZ24=",
-   "module": "sha256-No4rXA43P0HACHGBm0/PSaZbUDuLld9t3uy8RnAUrvk=",
-   "pom": "sha256-kBqY9RkGg97j1yDTayuOhAcVLMTA/H5ZQTqYP8JITjo="
-  },
-  "io/ktor#ktor-utils/3.0.0": {
-   "jar": "sha256-KhfT/Xw0P8joWZ4YGu61WK9gg97quti+DONF/yODxHI=",
-   "module": "sha256-ycYexU9YjOSZHvczyapSggPDQV3d2mJS/sxpLk5sgyM=",
-   "pom": "sha256-I7S5AYs7mWJg4MgMDskOaOQgknoBshGwqkZBa+NDkOU="
-  },
-  "io/ktor#ktor-websocket-serialization-jvm/3.0.0": {
-   "jar": "sha256-Xbqz6z12xUytvAAfC1DEK9ypIJIcKuLGnMCBg6DsM0A=",
-   "module": "sha256-0eyfafctLS7fjzXprokVGSMPbvj17Y10IunQO+d7s9c=",
-   "pom": "sha256-4YgNYCDataGuPj6V+Sp+NxpC67ddXbp+DovuLvyUsNk="
-  },
-  "io/ktor#ktor-websocket-serialization/3.0.0": {
-   "jar": "sha256-5AGS3sjS8nW1CBCTYUwci8XWzz9Dg0GmVK241fmFwnE=",
-   "module": "sha256-k+e4Y1Helw6ePdNX1gkxKjmQAFku8/FRs0VsXQI76z4=",
-   "pom": "sha256-exvxu8zgYx2lyIa1b62xwd2aPTqLDL21Lp56URCPx5Q="
-  },
-  "io/ktor#ktor-websockets-jvm/3.0.0": {
-   "jar": "sha256-dQt7iJh6EZ+jK9yt14FVV8NWNYe7temFx2l98hBieaM=",
-   "module": "sha256-9PY7ei2ivWRtfqoKU8pULQE4YkuMTKMzTEaK92lxizc=",
-   "pom": "sha256-+aeJOtYmEras6xdL+BwwdUGKIJ15JodU/XnYKKAM9Tk="
-  },
-  "io/ktor#ktor-websockets/3.0.0": {
-   "jar": "sha256-phi7sxswNCc9YhDNMuTD5OJ+2vi0npU/Kf9vQdfcso4=",
-   "module": "sha256-fOCebPFtIZtUgJ98HXjDuuY3LAEmB+IEgVbGaeKiGF8=",
-   "pom": "sha256-eNL1rfAuoz38I4lK4bYLfhbKJiGwPmKBOlEgUMgBMlI="
+  "io/ktor#ktor-serialization-jvm/3.0.3": {
+   "jar": "sha256-eOsgTktY+TV81/XHqS0wFRhIjHIb7+22w4MtxMMqA1Q=",
+   "module": "sha256-/QBBxiRStmOzKZA4TZBkWEXHu72N8d/NUtQzDDyNBII=",
+   "pom": "sha256-L3hCaHUSjqN/PO03owpHhwxgQ065Ifvco5DxoXHRNAs="
+  },
+  "io/ktor#ktor-serialization-kotlinx-jvm/3.0.3": {
+   "jar": "sha256-EB+pOpuwobcNQQg0u60+egYKXrjaC6dvPG8Ac3reKOo=",
+   "module": "sha256-brj7UBN/2ybWXxEHLnnMNY+Mhghh7cZ7ehUmJaJHdCI=",
+   "pom": "sha256-re+2TEshFGtgUXi39wsiFsKlevaAHfYLw1btwVldgm4="
+  },
+  "io/ktor#ktor-serialization-kotlinx/3.0.3": {
+   "jar": "sha256-d+tmgYc8Fv/Gd5OVY3Qw+jldzIphexA3aRXYzgD6QmI=",
+   "module": "sha256-7ceDs6ZgpkliVP5DkM2cyYzYZ/rin3zj7qME6+ggWYk=",
+   "pom": "sha256-+LhknmxsFP1A3FRXQ5RFVYqkLGPXXf9qDR9wg8M/S/A="
+  },
+  "io/ktor#ktor-serialization/3.0.3": {
+   "jar": "sha256-hbl5HFFOpCYvCJ7tuUpE5gsftThNXTmGe1graLzsOyY=",
+   "module": "sha256-zNWcxlrfzXolXF7GnTht+PlrCMN/EYA2rgRS5sxHYJE=",
+   "pom": "sha256-aXBtaEGsAqiUDblGREJSlxFRhEn/QI5fswPnA7jmMEQ="
+  },
+  "io/ktor#ktor-sse-jvm/3.0.3": {
+   "jar": "sha256-X7/Cgzc4vCg9W7hGS/9I4I57UmAU4O/1go76nmm//fM=",
+   "module": "sha256-+mOIQpHIYZJF2avYNOF90DoXhfgVcJWEv5tpp4HWfJg=",
+   "pom": "sha256-Myqry2VHgNg+av6BCr133TFLIiD/JD/oqSnpM13g5Nw="
+  },
+  "io/ktor#ktor-sse/3.0.3": {
+   "jar": "sha256-7UrTKpWceOcN/fiDCXe489m8Cuub94+umWWLmFk9YqM=",
+   "module": "sha256-PMJac3BDqqM8hGZOEvxnLuOtMqR7yEXb3ah+HK35Zuk=",
+   "pom": "sha256-Fi+u9BKf0iyy2xutw98lLUWPhQd/3+c8KfQNf/nKDfU="
+  },
+  "io/ktor#ktor-utils-jvm/3.0.3": {
+   "jar": "sha256-SUjsATtxQX//yuGH5Kp5Q/JOr5ByEKSsm/hTrycTG3I=",
+   "module": "sha256-pUPSg/HrmPaqG6UGdA70M4bSrhUglhRZDHcZ5EJRhLw=",
+   "pom": "sha256-+EoAVAjeC5x63M0Swmo37DD0S8ifmHw0vQAhDJahAuI="
+  },
+  "io/ktor#ktor-utils/3.0.3": {
+   "jar": "sha256-s/8OYxM9DE/GuIQplcuV+ylq+ruYCkLx/GqK5dDm2SI=",
+   "module": "sha256-OreK94PHMrIAxKy/ZpsAYPLPmASAedqRJ9ycdZEv7PQ=",
+   "pom": "sha256-lxYtdXQRaUWqtTuW0D4IIuXod/xrIqHfSeDqmTcB7Hc="
+  },
+  "io/ktor#ktor-websocket-serialization-jvm/3.0.3": {
+   "jar": "sha256-gM3P1ziUjhI3ROJFNKdS6Qs1OzSFpcSMivF6JGepbnY=",
+   "module": "sha256-JgMKXx6mhHZwPTb8FLNytaijylYJiJ7Wcp/oNtFhNew=",
+   "pom": "sha256-zw633JtkOewYf0fToZM2j7hXItxp7J8THa7uprqcyG0="
+  },
+  "io/ktor#ktor-websocket-serialization/3.0.3": {
+   "jar": "sha256-Tyc3rI8MQRsTZU0Gv6snnKNj+U8xfzXDSRE66cgmHmM=",
+   "module": "sha256-f3JJr4JRNr/obL3xhgLxOPo48O2dMzgyRrvgfBi9KBQ=",
+   "pom": "sha256-YO0NZykauR5ZJ7e9mD9JZ2KzGlmVdWdRjYoHyI2syic="
+  },
+  "io/ktor#ktor-websockets-jvm/3.0.3": {
+   "jar": "sha256-TssI0z3A18nWuUOys+cG89Vfq+9YSwxy+y8MW6ig63o=",
+   "module": "sha256-GA/D4l3iTChPv0G6Dzs97Vbo83mV9M50pdIviZw/yYg=",
+   "pom": "sha256-QnP9T07krB1l8+i8irj2fgiMkr6P7sf5TVGXMzyDyhk="
+  },
+  "io/ktor#ktor-websockets/3.0.3": {
+   "jar": "sha256-D1GFDwNsX2noVgIl29G+fmsEI1RdUhUH65K5SsB9Nak=",
+   "module": "sha256-hqDKckpORnFUK5NH3PfR1V1bkt/ou6rG1aCvgCiVLac=",
+   "pom": "sha256-M70CqHGUfJU4yn6CZe6vbWm2Tnj37M5UXwGEtssE6Rg="
   },
   "io/netty#netty-buffer/4.1.93.Final": {
    "jar": "sha256-AHx9nDeN8C05BWfQ1931Qv/dsCG3MT2/UCOSET/6uwg=",
@@ -2602,374 +2717,403 @@
    "jar": "sha256-ew8ZckCCy/y8ZuWr6iubySzwih6hHhkZM+1DgB6zzQU=",
    "pom": "sha256-yUkPZVEyMo3yz7z990P1P8ORbWwdEENxdabKbjpndxw="
   },
-  "org/jetbrains/androidx/lifecycle#lifecycle-common/2.8.3": {
+  "org/jetbrains/androidx/graphics#graphics-shapes/1.0.0-alpha01": {
+   "jar": "sha256-fRWT0OiKP6WUshsOKKkifJtCJsl1Ugm2RTUeJNSAhEQ=",
+   "module": "sha256-wLtcSroZOUNjR9QEZE6StQZ+dY0ybR5ZQL112WbAn8M=",
+   "pom": "sha256-QrLk2M0JEkpN1tScCYJAJkKRPAYvkYBeCc2zf+FAf30="
+  },
+  "org/jetbrains/androidx/lifecycle#lifecycle-common/2.8.4": {
    "jar": "sha256-lzcRGdyeJgTqeMVDMwf/DxRy6IYt19/vXK3ob0IW7co=",
-   "module": "sha256-5JuLch7lfaXG+S0aivzDvCcuJblDHcJWwSrrawMhurE=",
-   "pom": "sha256-52FqxzlaU7v36UnOhS7Rr0Bzk5+NwhxY9O/1meAWkMY="
+   "module": "sha256-o7yb3i/+/IFT1Sr8WAQms4rWV2yuE0a7jIPbzFBvAPQ=",
+   "pom": "sha256-BjXG8hQBtELWxoStOF6vEfzeJDv7dZbGk62+tZPwobM="
   },
-  "org/jetbrains/androidx/lifecycle#lifecycle-runtime-compose-desktop/2.8.3": {
+  "org/jetbrains/androidx/lifecycle#lifecycle-runtime-compose-desktop/2.8.4": {
    "jar": "sha256-weUaJG5p4jfofSib4Ivr2NQG/+n/YKEl6PIHLbYRmWY=",
-   "module": "sha256-ftq2glUQ+28CDc0pDS5Z5EZpYM55g9j+0arRwcwlOgU=",
-   "pom": "sha256-3oQAyt0q08lXhEGdyH+sNu8E2tFIGCQmKtuTB0ksmGk="
+   "module": "sha256-x55RdgcihHN1i5WIkdcSS7CaFZRqXEof+5DvPP+xGfU=",
+   "pom": "sha256-R0gxXXQwmLRVFvSZdM4854w2efSmaOw5tTjBGmRa4Bg="
   },
-  "org/jetbrains/androidx/lifecycle#lifecycle-runtime-compose/2.8.3": {
+  "org/jetbrains/androidx/lifecycle#lifecycle-runtime-compose/2.8.4": {
    "jar": "sha256-vKChLI38r39zQPaueEeHVboKrLX9Amzaqu0ETR6i0dM=",
-   "module": "sha256-G5XG+23rwAEIPjOJRd5yxUe2ZSDxEY5G3XsuarqZhqE=",
-   "pom": "sha256-6rBzZerUBu/WAlH50jaJfSkFOjnQZ3OvkdjAdMGTBJY="
+   "module": "sha256-Q7eeNCcX8sx9rQzddNUawtwxbEhmj3jfJsIc8GleED4=",
+   "pom": "sha256-UofDvv5hVYWLH9njHp2UwCQHN3i/fY1Bs4dasp70Gsc="
   },
-  "org/jetbrains/androidx/lifecycle#lifecycle-runtime/2.8.3": {
+  "org/jetbrains/androidx/lifecycle#lifecycle-runtime/2.8.4": {
    "jar": "sha256-oFTwYuKeqeEbC/wOcjyMMmHxM61wv9e2SYvLVqakFxE=",
-   "module": "sha256-0GDrglEvHdCEbcJabjvoR5y7uI7XbuW4KOldzTXH6R8=",
-   "pom": "sha256-afzhSdyS2GswVk4ZAdZDNQWi/9ATIDxEj7FNQUBQJlE="
+   "module": "sha256-t/5oq5S4ncDF1wWltk3LDDyDpITimPNfA2x5cRZgHqQ=",
+   "pom": "sha256-DQ7wsV76yiXtdgT6FB0OjT+6iU0wl511DVBpZrZg0Dk="
   },
-  "org/jetbrains/androidx/lifecycle#lifecycle-viewmodel/2.8.3": {
+  "org/jetbrains/androidx/lifecycle#lifecycle-viewmodel/2.8.4": {
    "jar": "sha256-aFRIUvdm0yJNbF4MfGG4Pg1xUGOvM6JtVu5iaIco37w=",
-   "module": "sha256-C97hP9XDeEeYwpHraD2vz6sWQEA0nn6t2SOLo9XTKIE=",
-   "pom": "sha256-+LCPTAjUufxBcNjR+aIDEpGk0K9yzodSLPwsl5LMANo="
-  },
-  "org/jetbrains/compose#compose-gradle-plugin/1.7.0": {
-   "jar": "sha256-F7ch4W8bXBAaduFvbz0rw//+rit5zD759BhW7Y7B85I=",
-   "module": "sha256-BgNU2R7hwMVPCgs8GjzutD7Uv8qjm7O9JgbbhYaragg=",
-   "pom": "sha256-o+Zmvd7k+urvSEO7TZET2yxjKpeX3TjuHUYa8lk1H2g="
-  },
-  "org/jetbrains/compose#gradle-plugin-internal-jdk-version-probe/1.7.0": {
-   "jar": "sha256-IV3fOk357eYF4cgjSA6zkOZK47RCh9MGyYvUD/iaYuQ=",
-   "module": "sha256-j86qapHAzzYaZkd/j1+SVfEMbglErzABHeJYSuoohz4=",
-   "pom": "sha256-JuhmPnnXa/BIj8w/JeFK/poQlJlAPu4vKrlvu+z0WnM="
-  },
-  "org/jetbrains/compose#org.jetbrains.compose.gradle.plugin/1.7.0": {
-   "pom": "sha256-9vpXaz9lXUXmgnqrC0sOaMOXr4hr/axkcd9jacqecu8="
-  },
-  "org/jetbrains/compose/animation#animation-core-desktop/1.7.0": {
-   "jar": "sha256-SbWk6POl6EcCRQMlwBdWiNVcShKXPPwaGjbmTxj9+NU=",
-   "module": "sha256-dUjThL4ILmK3T835lfj78lJcrMtGEU17H/zkIAO5Glw=",
-   "pom": "sha256-up2FWwjkrEa8OaiVih2ummFqQwTiyoVwiVsileelCAU="
-  },
-  "org/jetbrains/compose/animation#animation-core/1.7.0": {
-   "jar": "sha256-ln8031R8dRUQ4aeez1B/KpkP4soFTJ7IVhEI1rzvS58=",
-   "module": "sha256-NP5zUz8vp9by6JeWNiLDdvWYLrpGkvW+1zNK1K+HcQc=",
-   "pom": "sha256-0PJC/klRLsOP3UEzWbLdy9PIQ/+LMKhV8zO9Op+wPLQ="
-  },
-  "org/jetbrains/compose/animation#animation-desktop/1.7.0": {
-   "jar": "sha256-XkDy/HvIy0IkPPp9c8YxoXs9mHSvaIQa0+93j3BmO+M=",
-   "module": "sha256-vkvwxfvDqIynp6tHVOhCk07URUlh8m3S+0mqF7ZhnrI=",
-   "pom": "sha256-FSFz0u3LvcFx4sZkYuXqlT7IkwpykPyQF5cUHoXFiTA="
-  },
-  "org/jetbrains/compose/animation#animation/1.7.0": {
-   "jar": "sha256-uyegrYK2UqtzRMhFUDi2HKwUwx6CFovdgfz59apL3tI=",
-   "module": "sha256-kTPWeIulfh1cAk09qH+euuIvoatcwIsDD5HS4uFZdmE=",
-   "pom": "sha256-L//BVM1KS/txnyNExZYS7x+gCdi1DKcTfJqLGFyiru4="
-  },
-  "org/jetbrains/compose/annotation-internal#annotation/1.7.0": {
+   "module": "sha256-YdkxJsnivTyFp0+XrYFbxhi5A52bFIOz9OXp6Ayc+Bw=",
+   "pom": "sha256-7VnmgyoqJ4xsYcgDMqFxWJmewWE90Cvir6DZ/PMbvfY="
+  },
+  "org/jetbrains/compose#compose-gradle-plugin/1.8.0-alpha01": {
+   "jar": "sha256-3hahw3AvNbNX3Cu+cGXKLtLA7KVthLIlGTFWY5Ma+CM=",
+   "module": "sha256-BUQoXEv92SIyQifY3nCHqNtVTBss7kuGMFHSTyc/X1U=",
+   "pom": "sha256-80Cdo/6am5WGOS/nBCszn6N9aZd+OhDQ9F5IHm35sQA="
+  },
+  "org/jetbrains/compose#gradle-plugin-internal-jdk-version-probe/1.8.0-alpha01": {
+   "jar": "sha256-GsYKXKw7ps4pQeQ/m2Lph7Z25xxJYBsyQxP7v1V0bT4=",
+   "module": "sha256-3bC1adr3ZL7VzFxq4xErP4ysf8KizpNpojJYa8+gxuo=",
+   "pom": "sha256-Wt9gqZqvgQl2x1x85YI/2sUlNwIdUVv4B7dX7TwE2o8="
+  },
+  "org/jetbrains/compose#org.jetbrains.compose.gradle.plugin/1.8.0-alpha01": {
+   "pom": "sha256-T6vHnFbI93nTAmzpt2CeuhXrAS9zUAew/Hohnt7RBsw="
+  },
+  "org/jetbrains/compose/animation#animation-core-desktop/1.8.0-alpha01": {
+   "jar": "sha256-HRcDzxMBvuHGGGBIDDExeYGDbksLSrCc4pJvxwsKMJM=",
+   "module": "sha256-cbbD4+3177P8I0jv07DJFNGNM3KgbYBrJmCvjgATTYg=",
+   "pom": "sha256-LR0wJSF/ook1mvvqbOY6RhtwjxTKuwmKSvFkcAGtoOY="
+  },
+  "org/jetbrains/compose/animation#animation-core/1.8.0-alpha01": {
+   "jar": "sha256-C07Oz2jPTPm62hThYyyXYEle327T7vkA77h/tZo3xLg=",
+   "module": "sha256-X4BKRHVCbxWHGkwDqV7ky9F+ozyh6CS/FkueG/n8gms=",
+   "pom": "sha256-rpofxIo2hdpyDvuEocJOQSpH+CzkvCX0mo0qdAHtxcY="
+  },
+  "org/jetbrains/compose/animation#animation-desktop/1.8.0-alpha01": {
+   "jar": "sha256-5n03y27s2gu4ytzr0oNs7/EC+h2rd/qqIN+4OXybwpw=",
+   "module": "sha256-jKRzJMVfFVFPTmg6LPhEeeAAmJhqtfdbAfD5r2Df55M=",
+   "pom": "sha256-FJHyV8j5+NE/26KdJH6txSaVi5G9jO1Phf8yEGwrZ0A="
+  },
+  "org/jetbrains/compose/animation#animation/1.8.0-alpha01": {
+   "jar": "sha256-wser/zEzpDGwN77Kxb1lebwiBx6cYrc4DwpL4Ij79pA=",
+   "module": "sha256-hQOFL72aNtAp5wXCtz/LbZycwGN/L845MrN9EbxoNEw=",
+   "pom": "sha256-Qr1uYGWhcmeErGGqOGtgOt+je1QyDuV8666Jh27R8BQ="
+  },
+  "org/jetbrains/compose/annotation-internal#annotation/1.7.1": {
    "jar": "sha256-sqg9fABDcJ5TdcAeILKOvuRG87gq7EiLa6zvMFOW02E=",
-   "module": "sha256-qUleTa2IlUVTYZnS6T7DUvZZkwUKVPdPRiMv2f3ymKs=",
-   "pom": "sha256-0oFVMe34ol4GEsYsuwZ5PTHekRdAyi8R3Lzgl6n1WYQ="
+   "module": "sha256-OBY3qiWg10JF0HpLhxPDjcUBtU+yWvnWHdwzMR9AFhk=",
+   "pom": "sha256-exANVYBe1I3wrGACFGbx1YcGM0wXJ9DQhRrNt302Ptk="
   },
-  "org/jetbrains/compose/collection-internal#collection/1.7.0": {
-   "jar": "sha256-4+BM9dHyfZujbGhkg11TUcY3ONPQL2FXmd28XB0L/AM=",
-   "module": "sha256-PS/V3z5VZdnA4cA8XdIjYizyiRVXIIYjJKME1SL3gEc=",
-   "pom": "sha256-YSpPsvay2ouT3ew6D21esxF2NhE+/aOt3/tV1iUJnv8="
+  "org/jetbrains/compose/collection-internal#collection/1.8.0-alpha01": {
+   "jar": "sha256-AijPYryQL2PIdvGC1yHiYtO5o+LLjqxrOAH+gE58utA=",
+   "module": "sha256-33WqEipkrzpeaS8JkYQpNxIfqgVdpfY29HsD6lQm4u0=",
+   "pom": "sha256-gB9eS+bOgVNMC3ffx45BneibvXrzkvvYqqx5TWre5Xs="
   },
-  "org/jetbrains/compose/components#components-resources-android/1.7.0": {
-   "module": "sha256-1w7u1mCwPnCWFQwj6EPdZXWby7w2EwD0/ooyhT6CcSQ=",
-   "pom": "sha256-pIG3PAFB7EJjfzbXyesFyrJSUR6mhEFafpm7Oo7QTbM="
+  "org/jetbrains/compose/components#components-resources-android/1.8.0-alpha01": {
+   "module": "sha256-WM+U02X4J47ej3nTn+Dfz8fKe4ezZ+UfbTrX1mlKY6s=",
+   "pom": "sha256-7tG8TQMOWax1bhyWcCnurqkPfRih+KZtDxaxdl+aD50="
   },
-  "org/jetbrains/compose/components#components-resources-desktop/1.7.0": {
-   "jar": "sha256-FYS3Oejxhp5PNAUZ3JhNSkRYKoDvMj5lWZndsY3ZVMI=",
-   "module": "sha256-EzcdzRsTOPruGm88RmUXgHfMpKQV4tI0dkmDqKzJkxg=",
-   "pom": "sha256-vUT3nsuxa8W9OQmbXGsMZ80C0aa+UJFDhBeUxWIxXRM="
+  "org/jetbrains/compose/components#components-resources-desktop/1.8.0-alpha01": {
+   "jar": "sha256-8D1c3UKRBzLlAbthSdlZrU4uD74EClNcMTVXEQz2jQg=",
+   "module": "sha256-2zn8Awf/ppo2aslZO0sonh5QXc3XRSu8+Xw2vx2/CKw=",
+   "pom": "sha256-CeI3D8/2xu/XSXWIsoURZ6dS+KTEQfcSVJ8MIZyiff0="
   },
-  "org/jetbrains/compose/components#components-resources/1.7.0": {
-   "jar": "sha256-ArSt70Ju6JvXt9YaMmO09jW/eDbEjMuvJo25Ay+OAdI=",
-   "module": "sha256-SwnDQyZRdrenG7ChlMQpwhfOxF+Ncy9oZLtVuiJlJ8Q=",
-   "pom": "sha256-k40+o5fKQkmfjPSMySntJf2Zwp4E3tgWiT6ct8yN46w="
+  "org/jetbrains/compose/components#components-resources/1.8.0-alpha01": {
+   "jar": "sha256-hatvIkWoqwvXwellWVB5KDNFEWNwiGqs9YZIJq5gfJ8=",
+   "module": "sha256-Y4JAs9hB2cOfNtCDrXIR/q636wxUzXXcSycW5+rW9D0=",
+   "pom": "sha256-h7c0rCOq7UlOxDI3k6VklfIsy9agZ+Yxu46sYx8eHPA="
   },
-  "org/jetbrains/compose/desktop#desktop-jvm-linux-x64/1.7.0": {
-   "pom": "sha256-2/9VPqXxybksnQwdoeEr983HeciyDY+m/CotdzXJpnY="
+  "org/jetbrains/compose/desktop#desktop-jvm-linux-x64/1.8.0-alpha01": {
+   "pom": "sha256-YbFTCdSbp0XokizBqBweVQPDeDRYw6P6mFLgvgcYdgA="
   },
   "org/jetbrains/compose/desktop#desktop-jvm-macos-arm64/1.7.0": {
    "pom": "sha256-WIlrEnKu7QOcgli6rohipcNQqRgL5uaabEz8p9JOoa4="
   },
-  "org/jetbrains/compose/desktop#desktop-jvm/1.7.0": {
-   "jar": "sha256-YsgWBzGVzAEZ3B1msXhUS9t3Lvi+5IeZVFKMZ5ixfr4=",
-   "module": "sha256-Fl1IccnE3fepQGDfGDhdfsuzzefe543VqcfoC50GzZY=",
-   "pom": "sha256-Yh0NwEq1O74WPK6jTcSTGtMLjdSGLaJiqcacwBwnRPI="
-  },
-  "org/jetbrains/compose/desktop#desktop/1.7.0": {
-   "module": "sha256-MoK+qppv1rF8cjwisP+buHTi+Pvyu6B05D06P0FA8zc=",
-   "pom": "sha256-DidG/5FAzfY6or6Fzp40ciEZpGqfjaxzmrfmd++PRB8="
-  },
-  "org/jetbrains/compose/foundation#foundation-desktop/1.7.0": {
-   "jar": "sha256-nHUjEw15XuzenL87rqBNMOVnzRG3nnPT2ozgMdiyVug=",
-   "module": "sha256-KAvYX2tc6qK0ZjsNCQW+BBBuene86+Levy9YUOyhXaM=",
-   "pom": "sha256-eIJ76xavjp63Q9mdsGwvNFdPchxM5wiZZk+1gqFJfgI="
-  },
-  "org/jetbrains/compose/foundation#foundation-layout-desktop/1.7.0": {
-   "jar": "sha256-0shnwT/2Yy+YgOZ9q6sukwAHsAi5silQ/CzAdQCOzrY=",
-   "module": "sha256-+L/EbEm87ysEcgDQVrb1+ypMxnK75yq6xEdgxw+ITHc=",
-   "pom": "sha256-5LnUN0tJ2iugyII9LxZT52zNwrNgMvgBlIO2GDwGQFo="
-  },
-  "org/jetbrains/compose/foundation#foundation-layout/1.7.0": {
-   "jar": "sha256-QrUOJHLNXuGTKbS+FTDOc3/YT5S23mOKiXJypeK9Quk=",
-   "module": "sha256-v5mKtVotRpq9vDtM/FsjC6cXO6XX683caFiIHTlv9X4=",
-   "pom": "sha256-01z1/2PMSisctkVO8XxyOqvUdmZbiiNU4eK8vHuqCYI="
-  },
-  "org/jetbrains/compose/foundation#foundation/1.7.0": {
-   "jar": "sha256-ELOhv9YPC28MgEeiN9M1YMvx/AIeCU1z8GxPPyhldCQ=",
-   "module": "sha256-dBAoLbTrKC401OCdYUGEXmnYMzyZz53EK7Zdcy6oK+g=",
-   "pom": "sha256-TZE4B6HjVXgvg7UKR8pfJRMSJh9sTmXO2dXlLuXPEKg="
-  },
-  "org/jetbrains/compose/material#material-desktop/1.7.0": {
-   "jar": "sha256-JCX2UAVWD2XtcyGy+CCQeeTFMIWv/INj6G6CNilE9EI=",
-   "module": "sha256-z0mlF+Gh3u9XPp2oDp8pAfqGAPFCaUcWgt8UCL3QeM4=",
-   "pom": "sha256-CzPMG/qial+9yYnPjOqH9FyYEg2GxQzd2sylEy6tl98="
-  },
-  "org/jetbrains/compose/material#material-icons-core-desktop/1.7.0": {
+  "org/jetbrains/compose/desktop#desktop-jvm/1.8.0-alpha01": {
+   "jar": "sha256-2Fs6ip67CdNdBJYtUb4EBssU13pStEA/Eubz5Wg9shI=",
+   "module": "sha256-s8dcR+03nO0sGJCRwHxlq18fD157xN3IV7mQSWqrGsc=",
+   "pom": "sha256-d/QmsxwPERS5JXmzJCP/WkURNF9R9xV+LT+Nts7kUEM="
+  },
+  "org/jetbrains/compose/desktop#desktop/1.8.0-alpha01": {
+   "module": "sha256-ncEruuOgFLhB5LW2Hcq6cENAtEaicQ/HCuyAiSuF/ac=",
+   "pom": "sha256-C1XcAgBtUvRRswWdBb6m2V3vPryDgQExNLHrVJZVfMs="
+  },
+  "org/jetbrains/compose/foundation#foundation-desktop/1.8.0-alpha01": {
+   "jar": "sha256-/wlX+rLNjFXVkZZhs69+z4Sb4fJgFijERsDkqVWsh1U=",
+   "module": "sha256-6DZSFC9b3Ij4zipLeN2OmWs5aEYCHHVc5zzFhJPYJZc=",
+   "pom": "sha256-qN8TgWcF7+H/fMYu9vgd57EMDbNBS9WxdfGuTYLQmT4="
+  },
+  "org/jetbrains/compose/foundation#foundation-layout-desktop/1.8.0-alpha01": {
+   "jar": "sha256-1Nz1f5PBPjGsu2KJgxP/IOKjJEmVzr2Bw/xAk69qc4c=",
+   "module": "sha256-sKiRVnAjtcTgc0Zxv2/DWMnF/yL7N8CH746kCwC4KYw=",
+   "pom": "sha256-Fog2NyybBQ9bQBMq/36GyHLwLAK63pwy5zX1h/mlRUY="
+  },
+  "org/jetbrains/compose/foundation#foundation-layout/1.8.0-alpha01": {
+   "jar": "sha256-W+zz8YGBVeTqlhzq22QSdcxx26dyDgoksiW5B0yEoC0=",
+   "module": "sha256-CxcHuk0RFWaTSkLCQYNf6ODLN+ROCw4qdAl6w5wl08o=",
+   "pom": "sha256-r5GeQd19aStEwebOnWBegh9wBWg8Qjp4w0Ofi6Mk6gs="
+  },
+  "org/jetbrains/compose/foundation#foundation/1.8.0-alpha01": {
+   "jar": "sha256-veWOTZi8v1f1XaI99JDp48LTdPbK0qRbE4ELcOWO2Lk=",
+   "module": "sha256-n0f6uAlaKSwUuqAWj6I+FjK1pPiqO8AWtjSAHiZz2EY=",
+   "pom": "sha256-aEjK1m2W94JxvZVckeg1ld06MDTh4xZUEeDv3JGHfs0="
+  },
+  "org/jetbrains/compose/material#material-desktop/1.8.0-alpha01": {
+   "jar": "sha256-x3wvgi467WvgbhyIxrvhqEJtLvzcTOk9wci0Ag8+PW8=",
+   "module": "sha256-Orjkqu3rZ2e38MC3UMb8+/mh2xdRiggkpX+VjNMqctw=",
+   "pom": "sha256-nmw0dNN0wkZeV5NO+oSf5a+NK09LMKGZE2HhbtPOW7k="
+  },
+  "org/jetbrains/compose/material#material-icons-core-desktop/1.7.0-rc01": {
    "jar": "sha256-vPbIU7bbL/FI0tOq07en6lTZP8e0Lgr9hA622vGhxoE=",
-   "module": "sha256-JnGO9Uo/fB6pwaxLXsH/oGqsnhpv8/F7L5pbNmdtg14=",
-   "pom": "sha256-ngyYssNFfv3xRGpgILVsROKKdX7gXMFszf0P0d8kG6w="
+   "module": "sha256-yAV+ZSYDvUMajK4Lva6v/pi3mYWezeTrz6rWmD9TKMY=",
+   "pom": "sha256-A6sRbuVGTxfrOp9Ccxb1h0H+QuHOMZQ3/zCpZQIq6d0="
+  },
+  "org/jetbrains/compose/material#material-icons-core/1.6.11": {
+   "module": "sha256-VcHqxOfrTOt14Cav0FTk+LgZBVPgJ2zuvR/HdXisYcE=",
+   "pom": "sha256-964wavWzWSCtqddmkygHpwQ7vFLBD8DBVp+BohfGoV0="
   },
-  "org/jetbrains/compose/material#material-icons-core/1.7.0": {
+  "org/jetbrains/compose/material#material-icons-core/1.7.0-rc01": {
    "jar": "sha256-3loMJ34VmMEh0sRgbMA73/69BZ4ys0lN37hMCNUdpwE=",
-   "module": "sha256-rMLAqyILaqDk4sIEqZBy6xDmMQBHKP4iOHJmDBSmEmQ=",
-   "pom": "sha256-C+Mv5zjA4Zh1w3VbFwTR/MtVGEda0EjvwhgE4Or3J/M="
+   "module": "sha256-oGYnQ0OpNDaCC4vsc0DC7cBMtek21Th/3cmg0cxMv+I=",
+   "pom": "sha256-u0eiA3nxX+jrStlHCyD03RykYQ23Kq8jaZdoIqA6cpI="
   },
-  "org/jetbrains/compose/material#material-icons-extended-desktop/1.7.0": {
+  "org/jetbrains/compose/material#material-icons-extended-desktop/1.7.0-rc01": {
    "jar": "sha256-3FXTg9yoJ541ORflxak9GSqV58pPkm7lXuC0Yn+Z2GA=",
-   "module": "sha256-PCQq3pH6pwW5STITE/wOR1zWPDnfwQpSM4icS/IbIco=",
-   "pom": "sha256-Cb230io3hD8ya1SVbY9yV4rNG76qgcODLXZ7V0Y7R7Y="
+   "module": "sha256-fJUkFx1HLSEYZqpx1J4CDEJiFQO2qp+O8IDUyoorsHA=",
+   "pom": "sha256-vQWIz5QZmd2pxW99KdhWMRVZfFKcyFdWi/sWaH8XqmE="
   },
-  "org/jetbrains/compose/material#material-icons-extended/1.7.0": {
+  "org/jetbrains/compose/material#material-icons-extended/1.7.0-rc01": {
    "jar": "sha256-nnUXmWRicyD/GxtzAmklR01GX+t6idYpX40vZNxNQ6Y=",
-   "module": "sha256-t/96BSTuY06QLWhcDik95fvfT/cpwa+zAebWcdcV3V4=",
-   "pom": "sha256-pp8HAfEwGjtwKeIuvWsIeyrsai53MCVuy6DC6KeAy9E="
+   "module": "sha256-kyKTZ4AVNk+C9/eMii+GFdkrFRqKdUG/6yCtaggKkhM=",
+   "pom": "sha256-NsT2Q6Ixc0xUuzCwvUj16lUZpq/KyRheLr0hj2160yU="
   },
-  "org/jetbrains/compose/material#material-ripple-desktop/1.7.0": {
-   "jar": "sha256-xfa9+yKaF5SoOO0fMfcpmjtRYAS+/+GovMp1OqJovgk=",
-   "module": "sha256-B7kC5jjctznI+4cth4H32ggofar8YFtqQzjeCb9x2fI=",
-   "pom": "sha256-vSRBYXCH26PSjg6Q7r6hxafI/Ihzq4HfgC7fA1/blag="
+  "org/jetbrains/compose/material#material-ripple-desktop/1.8.0-alpha01": {
+   "jar": "sha256-06pcG1WBF8NaEcF/Ox4FU9zRcyduaWzflD1gH/Y/Qzw=",
+   "module": "sha256-d3rnAjKQxR6udT13M/U6v2z4FzLspsaqssFPla3Sj7M=",
+   "pom": "sha256-WoQUKGsS0Wn4KhEyeKWC0UqZhxXr6/8RgsMLGcRhsIE="
   },
-  "org/jetbrains/compose/material#material-ripple/1.7.0": {
+  "org/jetbrains/compose/material#material-ripple/1.8.0-alpha01": {
    "jar": "sha256-k4lak+wU/hmING03mgx3S3qk0usrFPIKfTp2vVDkgbg=",
-   "module": "sha256-3+f+laqzsdT/a4UqAVYeW7cAHnYI2A82bBGKLwf4VcA=",
-   "pom": "sha256-2fXtFA8I/nzleLHGPpsbDmiQY96bsiXzd3lqSRivPVg="
-  },
-  "org/jetbrains/compose/material#material/1.7.0": {
-   "jar": "sha256-lp++L0SKCBxkQOiNKP8Kn8aTEYd8+FhTxfntc7jTUhs=",
-   "module": "sha256-YPeQ2HDp+mhWiW756079/xM3wg0A+eyxGMKO2I3bQA8=",
-   "pom": "sha256-/PuHxleHr+0Z+kRiPX49FTKDsHPLpRXojeVR96G7wIs="
-  },
-  "org/jetbrains/compose/material3#material3-desktop/1.7.0": {
-   "jar": "sha256-k+/2Ln8fmEHoqoGS6JJwO+th/QtiUBG7xbtBcIKkUSU=",
-   "module": "sha256-HAWjsEfXmxXlL2sLPaxRjdx48PZh3Aay8BHoLGXN9q0=",
-   "pom": "sha256-PPKkVpDzATxXojGcHZ5cpRIQmPOSDABr7J9Ths6389s="
-  },
-  "org/jetbrains/compose/material3#material3/1.7.0": {
-   "jar": "sha256-Mk531GpPg+IzZBT0AfjwWss9wXAItC36HqwAmSyFI5M=",
-   "module": "sha256-lRdR4h5adj2J3tqHe2uwVH2xCn2d/CI8fxJI5x67y0Y=",
-   "pom": "sha256-U5TAiRfK3SgZ5LjvSVM9JXZgATW8PLtRF4qHxJ0s8Io="
-  },
-  "org/jetbrains/compose/runtime#runtime-desktop/1.7.0": {
-   "jar": "sha256-duMlBUe5yjyxpJwnKTOyXLO8y8m6Endd1hYaY9mqfPE=",
-   "module": "sha256-ZiqUSgPejSp9CbfiWeWtnsuwtXVLlTT96Bmu8JMtyqE=",
-   "pom": "sha256-7Uf+L55XEcEsa80nuhngjnRo4YwEtsKzJvvu39O/5/c="
-  },
-  "org/jetbrains/compose/runtime#runtime-saveable-desktop/1.7.0": {
-   "jar": "sha256-QwY2O+kOqr50uQDbTDLtHxXHVI5bMKcJPE7kDENrm4w=",
-   "module": "sha256-i+IsKSWAu1xT1OvKUmSgp1wyhuHnHjfiu9K7BjOFMyc=",
-   "pom": "sha256-kUeE0ejiOF053MYSE2t28DGUVJCt8RH74f3A63JPO8o="
-  },
-  "org/jetbrains/compose/runtime#runtime-saveable/1.7.0": {
-   "jar": "sha256-mDxRgBZ4q5xRf0n5h1ld/VLveJaN5tqE5veXYqVWtn4=",
-   "module": "sha256-830dEuwBLS/VOcZ+iu+6NxIfRnYoUGS30ZEcbLRGdbI=",
-   "pom": "sha256-MPe7+pWMvZEZSt9vYnx1K5tssUAzRJIk+KLKnryZXF4="
-  },
-  "org/jetbrains/compose/runtime#runtime/1.7.0": {
-   "jar": "sha256-XITDuxwbY2rjYDCg+Y1GKa+inhkqnHj1fyLOLI/2vJY=",
-   "module": "sha256-zUi/uatY5vDly8/o5Axn4ntnd2zbmWjN4IWnlhPFWe4=",
-   "pom": "sha256-tX39Qom2JiHOJHc4nx+BVWewBJxOmIGD9MgkO2XUTjo="
-  },
-  "org/jetbrains/compose/ui#ui-desktop/1.7.0": {
-   "jar": "sha256-suyv6mByBEYkxLZt4B1Ikf2cgLJohbA87QNszOrMDic=",
-   "module": "sha256-TV6orRcBQeQUghzsZ0xUR+gBIkSnj+OF61Aa36KxTHA=",
-   "pom": "sha256-gNOSOqqiGJwOKWqL0auC+sazT3ZusrFp7zT7VRVzVTE="
-  },
-  "org/jetbrains/compose/ui#ui-geometry-desktop/1.7.0": {
-   "jar": "sha256-S4bJYcC0vOeZUyn9V9Qznt4Ry3XX7JC8G5kTOWrdsw8=",
-   "module": "sha256-bNyw2SFZYEUO3WyuUWFI7MwiRqO2CFNiomCBbSJJWzk=",
-   "pom": "sha256-fsSL7vLrhj/TFEfA5slWtNmnq3vGdOA3Mw9oBQtZRz8="
-  },
-  "org/jetbrains/compose/ui#ui-geometry/1.7.0": {
-   "jar": "sha256-UPK8AERD9Pnvdfc4MOel6O8PB+VM9cR4p6q5xUAiVbM=",
-   "module": "sha256-FMOoC5/cUWvQMDAASGT7twMe/WVHYqtkF20LBj+cqUw=",
-   "pom": "sha256-QZsfystvNZCc+3voBwlNVjSQVri3Y9fN7W53EFGJ2NE="
-  },
-  "org/jetbrains/compose/ui#ui-graphics-desktop/1.7.0": {
-   "jar": "sha256-T7cOhyevDG4NRNj0v/ZduTQqlceZahgImP7XFxZ4fbg=",
-   "module": "sha256-iWWfOKlCpyNVehbNgtn4ctWFAiAblV8x3pWfTQeiau0=",
-   "pom": "sha256-f6b2IRLSDeHL3q7VDpCR78eb+BmB6RAWuZmIVs6VtKw="
-  },
-  "org/jetbrains/compose/ui#ui-graphics/1.7.0": {
-   "jar": "sha256-2KtnsO/p8bbsBSup42sNgqKKA7CYedT8C+g7ntNdenw=",
-   "module": "sha256-NSg3gfVnVU8VJmAJFFYA09nVwW762HNFjwNV9MAmnAs=",
-   "pom": "sha256-4cNg3cpYhZFuZ/VvCvA/s++/ZQDxVXq+h3+5C78QHKk="
-  },
-  "org/jetbrains/compose/ui#ui-text-desktop/1.7.0": {
-   "jar": "sha256-gOB+TKc597YSL2PpoX5oU7lHIg7LEYD43K9BnQ5GiZY=",
-   "module": "sha256-9PZVvGr1y4ru+J2OiL61CRJzlbVkuRgVp80Z0/2zfQk=",
-   "pom": "sha256-rb2Ei969/SWsriJ297EtIza/QGdarCnDzTZIHqIA7eQ="
-  },
-  "org/jetbrains/compose/ui#ui-text/1.7.0": {
-   "jar": "sha256-j/miuMk7AofY+oN9WwkXkjFoy5feoa2hqNSqe7F8nxU=",
-   "module": "sha256-ImJh7g6SCP5Igat+pR2e5vbz1RnBWx1rFUJb98FtWTo=",
-   "pom": "sha256-JNbJDk5Hb1IDxkD2sxZl7BiwIPAfLxZNz3dnVa1wYhM="
-  },
-  "org/jetbrains/compose/ui#ui-tooling-preview-desktop/1.7.0": {
+   "module": "sha256-UzOtmeBvEPqYeS5XZBNH418t1r3llQoTV7tgIQfzuqY=",
+   "pom": "sha256-sWBY50VOtp2dIa9AbftRrp77bxzBZ35Nw4dcvtIHkvM="
+  },
+  "org/jetbrains/compose/material#material/1.8.0-alpha01": {
+   "jar": "sha256-4FqBfP5ndwJ1FWdcXjQFStZ1U/Wec5pIdkK7dWaPLCs=",
+   "module": "sha256-22xi3a2XSJIiZo3NpnHv6ekz1QOt38YoDepfX0P5TXA=",
+   "pom": "sha256-PsJ6YkF87K8YGMuxW96paVTaib8UBoOrK0Lkhyi/4Gw="
+  },
+  "org/jetbrains/compose/material3#material3-desktop/1.8.0-alpha01": {
+   "jar": "sha256-mLaZzdeJLTDszZKYwlURzHvh3+9+ENNlnyhxqhZBTPU=",
+   "module": "sha256-M+hezgPbJVH7EJdsX0DHJLd4bChRU+ONKSNlVjGb++o=",
+   "pom": "sha256-GZIxUufAE6aU+N/Eaq33fwbzB+Tr9YdbkV2zwc7vwpA="
+  },
+  "org/jetbrains/compose/material3#material3/1.8.0-alpha01": {
+   "jar": "sha256-H4cTxY4BYOVYdq40BNeUdZEy+hPrQMHWjNCFpCNo5Fg=",
+   "module": "sha256-ZJTwlNKtGmiBMfVkcrsQ1WnWkHJHQ/WBj+N+60e4SYg=",
+   "pom": "sha256-b2QcW8FfjP1Ttg+Q6vrdBqv7j7RZeBfAKPM4MtnL45s="
+  },
+  "org/jetbrains/compose/runtime#runtime-desktop/1.8.0-alpha01": {
+   "jar": "sha256-C2k8vSeMDlISdgi1h782KFVz0/I3HNofoZv6djZ2mj8=",
+   "module": "sha256-G3w3L3Ds4y68HSS2Tr7SMEA/8dIlN47ZPk50sqF3RI8=",
+   "pom": "sha256-c5dOTqdnYGRyqmg1YebsmHENjBl3nG82k/PcnOgtAEE="
+  },
+  "org/jetbrains/compose/runtime#runtime-saveable-desktop/1.8.0-alpha01": {
+   "jar": "sha256-n+00fE9o3QY4zJgGD+Bz9wS9GGuJQB4SI/LJ4WNRdr8=",
+   "module": "sha256-pvTReyDDjLqS9bcy490R7xK8GT4WGLZdJATIXcPWttY=",
+   "pom": "sha256-5XOn0lGEM3KBNMQwLTyUdQj3dBQz1x6Dgucbena1Zxw="
+  },
+  "org/jetbrains/compose/runtime#runtime-saveable/1.8.0-alpha01": {
+   "jar": "sha256-tvzXL4v30YmhO75zOgBH85EfOPg+3BlYE0OfKswYUjk=",
+   "module": "sha256-gsgvIGL6tchg0dNanoZ/Z7wvN5at9jett6JjoDd4kDY=",
+   "pom": "sha256-2UzlBSu1hmlltaU5RgcrfSFS15hwV9B2qIADsJfGiWY="
+  },
+  "org/jetbrains/compose/runtime#runtime/1.8.0-alpha01": {
+   "jar": "sha256-8b+jwAYGHUPRQhoFjpTrYKF2FXyXqxP3lKqi6WNlm+k=",
+   "module": "sha256-riqdranUGCBv+2dSuSKd2PREhAfsYg25pdP9oBN3P0Y=",
+   "pom": "sha256-iu/tiom3RlLf7hrgojep2VY5ovC+vZWwp1Kna4exsZ8="
+  },
+  "org/jetbrains/compose/ui#ui-desktop/1.8.0-alpha01": {
+   "jar": "sha256-G3Q8Q/vt7btw1UT0ARAMxsLugye/N1PJ8CMbcRFRlAM=",
+   "module": "sha256-KagkNz33Cwel9/MTW1BR00swBugk4fkDj47k16mzuX8=",
+   "pom": "sha256-R4yiCDVT5a4lqcGJazbfEw4RnyDFu3aYNuQrjAD9bXA="
+  },
+  "org/jetbrains/compose/ui#ui-geometry-desktop/1.8.0-alpha01": {
+   "jar": "sha256-YQuty++iS/gxNGJnw4VXiEZhocUzG8sJD26JDw46n7Y=",
+   "module": "sha256-lm+OcRre9PrPBIU/WyabKv/Ony8s57i7KkLC1s5SiUU=",
+   "pom": "sha256-SXtA4lY4BEpM5z8GlXdqzoRZr+LZovQQgIr09Gi/8oU="
+  },
+  "org/jetbrains/compose/ui#ui-geometry/1.8.0-alpha01": {
+   "jar": "sha256-BDlidGhbkSnnRFGjDjUMQrdSebBdBkKdtipxt09ElJk=",
+   "module": "sha256-/9lQOYYTqudwsdDNOXoqkHZAwEQbxsYcEff3n15bO3Q=",
+   "pom": "sha256-08Pq4fgWrn9SNfkYOw6sTsQbs5YqYhpcxp8GlnUdpV4="
+  },
+  "org/jetbrains/compose/ui#ui-graphics-desktop/1.8.0-alpha01": {
+   "jar": "sha256-4osIRnJ76FRLn4WwwiNHs79PX82rpiOwurGL+2+UMxk=",
+   "module": "sha256-1TykST7JFRuYJgi3yd23pJ3nnjd9wd20wYyx6mncugM=",
+   "pom": "sha256-O6jpD+CgoGDQ0PndQyYk840hjmzeCTGIqHW0DTTViLw="
+  },
+  "org/jetbrains/compose/ui#ui-graphics/1.8.0-alpha01": {
+   "jar": "sha256-SL0873PN64RI/fC4zNxvJtJFTLf/cWpmId5Vr29h2Ww=",
+   "module": "sha256-pOLJV4O+uOsAgrAg+a0q9DypVrUa8gTUug7l2WJyiJ8=",
+   "pom": "sha256-onu7Jq/blbgRnfXQ2qldgy8HsjU/c3Og1NY7O8ZX7GM="
+  },
+  "org/jetbrains/compose/ui#ui-text-desktop/1.8.0-alpha01": {
+   "jar": "sha256-6wCDp6HK+BqTmGjfi4XvflVhNKTWfv4EHa3En0riEZo=",
+   "module": "sha256-06fz7vCoE/Fin5s/puMMBHpkCnXGCgullI39dxbdWRs=",
+   "pom": "sha256-KokK6KzRtjnWHI/hWal+6LR3ogZ4qinHNEq9a9x5Is4="
+  },
+  "org/jetbrains/compose/ui#ui-text/1.8.0-alpha01": {
+   "jar": "sha256-cVv8BHMUrP/R2KdhKQzQB3yjE8Hi6zAd5kZhTJ+k5E0=",
+   "module": "sha256-xkINXI3wPEsodI/QUavJELILt/LQDXpax88dU9GexL8=",
+   "pom": "sha256-tkytdUh1IxPb4cXtN3zbtudx3Ne+pPkEovuN9ezH/GM="
+  },
+  "org/jetbrains/compose/ui#ui-tooling-preview-desktop/1.8.0-alpha01": {
    "jar": "sha256-xc+tCxJel42RX4tMOGMLxdVI5Z/ooOg4wMyEKDxgWUM=",
-   "module": "sha256-v5EB4n48dWgCKkjaGOF7LdiIe4LN6dHQMjFummDH948=",
-   "pom": "sha256-lKYRZropAXUomq3Xtu5RSZ3l/gO/xuSCCeD9tagfHm0="
+   "module": "sha256-xH7z7C47ubDBFFlyk4CEfYziha/+wkWAayZSwXUzYGk=",
+   "pom": "sha256-nm0hYhBNqMt0ihDS8VkaPA4VtCcFIpy7hv3YvaYoP5w="
   },
-  "org/jetbrains/compose/ui#ui-tooling-preview/1.7.0": {
-   "module": "sha256-vxGYhRsMn71B1NrnhLB9W8GJ10mpeeeTPZlJ7pRDca8=",
-   "pom": "sha256-InPHq9mcpAqDjqEBFrZh3ETnMHv97VkeJj0UMWnvUi4="
+  "org/jetbrains/compose/ui#ui-tooling-preview/1.8.0-alpha01": {
+   "module": "sha256-9Bhv1W9UPEjioxmeh5J0VyA9OOkdFemt7n/ttTyrSek=",
+   "pom": "sha256-GiwwsZCg8eGXe2RE2AvvhKBtCh1P2QlJnSciKrSIpks="
   },
-  "org/jetbrains/compose/ui#ui-uikit/1.7.0": {
+  "org/jetbrains/compose/ui#ui-uikit/1.8.0-alpha01": {
    "jar": "sha256-GhOzmt860nZ/ln92S6Cg0u0qLQnu8xDyLSwDBNe9pss=",
-   "module": "sha256-VxLoIbC5bdlwAcQY7Kn//A6kabpF7ng7uJfRgBiPPyA=",
-   "pom": "sha256-Nreuwus6pSUI+00PJFLFTWhQUzCBQt4/VuQxeC/eXAM="
-  },
-  "org/jetbrains/compose/ui#ui-unit-desktop/1.7.0": {
-   "jar": "sha256-WYtS4lftZ0FFaUuXkKc4OpD+0uxxVLoJrOSqmDxlsaI=",
-   "module": "sha256-OcvNe7cG50of60dPMyN3Yp2++MXhOXEu4UmbaPigL0Y=",
-   "pom": "sha256-H2Xl5/BcnA16opnEaxRn6hCZfWGjzxlpSisxMv9xQKo="
-  },
-  "org/jetbrains/compose/ui#ui-unit/1.7.0": {
-   "jar": "sha256-QdpdYcVod7W10B4qK8uWfL+vTUXBoaoSTAYBx6PedOc=",
-   "module": "sha256-gHp2IZXLdkSswLTc4hNI7S/d1BY/Sj0BqcTtHPyPdpo=",
-   "pom": "sha256-kHISejq/Lk2t0bxv/2fur35nvk1i7MqZmxF71+ciOaM="
-  },
-  "org/jetbrains/compose/ui#ui-util-desktop/1.7.0": {
-   "jar": "sha256-Fh3Mc7kp2mHO5QBF6W+wLxYzw28You84tcLETDhga1I=",
-   "module": "sha256-cbDYKrQiAZ/AbpsSDyTqmSTFm8D1tc6W/iDUye8Zdmg=",
-   "pom": "sha256-DlkctYsmNXdtlnpyrb6aOvb8Q8db2SCodxVlE3kE+uQ="
-  },
-  "org/jetbrains/compose/ui#ui-util/1.7.0": {
-   "jar": "sha256-cMKLKyQxS0t3mMq2qy+v53tHyS3qIvD8Il/lx5rHn3Y=",
-   "module": "sha256-dnIxUWYxsugkOSHP2cFIhifjjLIEidOXNFHyagkGLtY=",
-   "pom": "sha256-Y4m+v3a9SXezAteFEOukGIGipqplqyP0eYJCSUDtS2M="
-  },
-  "org/jetbrains/compose/ui#ui/1.6.11": {
-   "module": "sha256-Z5lkk+C/fOHwl4SUz9hM8kKEUQfktYcxHpO72XMLJFI=",
-   "pom": "sha256-TfLxK8+p2L2aVwxn6OT7UlIcDmhFHAVGHFc6SUXuST0="
-  },
-  "org/jetbrains/compose/ui#ui/1.7.0": {
-   "jar": "sha256-nyVs9/d8fUtm+Muexe4JWSAKuQvQwJ1vXtEsmQKlhPg=",
-   "module": "sha256-xb2CXBAf7xnylq2gc7yfRJidpOgoMM/03NPBfEGtfJc=",
-   "pom": "sha256-zXIIZEtdLIv8p5ThqA+n6Kwp3/WLidKeoDDYPxB1EOA="
+   "module": "sha256-YQYMivsxKw4IN+KKdbRxNW60q8TKbifAphF2BO47TGc=",
+   "pom": "sha256-UCNYduD3/tneY3ehBqXbm4Shx7NsV012Ct0OfASkaQM="
+  },
+  "org/jetbrains/compose/ui#ui-unit-desktop/1.8.0-alpha01": {
+   "jar": "sha256-dPxcH0T/c1gSbzA1rwWsTnHhv+lNjxuS5ayOoNqvmQ4=",
+   "module": "sha256-jWSWpUdoAjw8vpPDiCaK6Jm7Piu6y8Q8xWxjPJMTnF4=",
+   "pom": "sha256-MvAPZ6Ov+djVOrVx7bLdqjcMHQAckgXB0sVt0YfCmvE="
+  },
+  "org/jetbrains/compose/ui#ui-unit/1.8.0-alpha01": {
+   "jar": "sha256-v5QbwfKXxI5TR+CdFdpc5Ygc0Xuc7Kcy58Hreiaq++U=",
+   "module": "sha256-fhD/n3DNOHb5EEup36UUcC2iyF6DD6J42CZCz9bNbzQ=",
+   "pom": "sha256-kTkP3jEOf9tChLFt+3jhXaQd+0k80+dJtEetcvi7YSM="
+  },
+  "org/jetbrains/compose/ui#ui-util-desktop/1.8.0-alpha01": {
+   "jar": "sha256-4ppiiscNWAWnGNfmIddtHLYffq3shBELgluN5CBHBOo=",
+   "module": "sha256-CuXWJ4gmUUHxjoEZcqjSDqBVg04QtLY3aNRyGKQt82Q=",
+   "pom": "sha256-wwy9bcFG0rGK9jirFbVviC1Zb66aT3z8bN1wg9moqus="
+  },
+  "org/jetbrains/compose/ui#ui-util/1.8.0-alpha01": {
+   "jar": "sha256-drVVC1NtpTd8RgvU1JTn1nQQBGCfrT6bUePqesm4mII=",
+   "module": "sha256-dxHfWV3xbmaovg9ktldQ0VTjrrELEQmKAZMh273KXfY=",
+   "pom": "sha256-Aq+FtSLM6fp+pdao5ph4d8vpOjVVvHCM6AThbceToeU="
+  },
+  "org/jetbrains/compose/ui#ui/1.7.1": {
+   "module": "sha256-LpKRDBxZrLBjrmhWz5VWwlH9qMCtRsg6Tka/flenza4=",
+   "pom": "sha256-RWT33DQr7tal9G+RaxkLMe0rEgcK/ZfXXmNjSkQt9lc="
+  },
+  "org/jetbrains/compose/ui#ui/1.8.0-alpha01": {
+   "jar": "sha256-fRdNrpn/4LTBKq4ecSTCRv6MwZ1RjDXmA1/C/huTO5A=",
+   "module": "sha256-1OMx/0jyIlUnnWgcbLaJKJatHG90pDMuva0L2VcbyEo=",
+   "pom": "sha256-U1z4qmGGAGEu0vuxm971AogjEdLAVHMxKKoBVUh+Dgg="
   },
   "org/jetbrains/intellij/deps#trove4j/1.0.20200330": {
    "jar": "sha256-xf1yW/+rUYRr88d9sTg8YKquv+G3/i8A0j/ht98KQ50=",
    "pom": "sha256-h3IcuqZaPJfYsbqdIHhA8WTJ/jh1n8nqEP/iZWX40+k="
   },
-  "org/jetbrains/kotlin#compose-compiler-gradle-plugin/2.0.21": {
-   "module": "sha256-eP8Nm7m6KylBJw6aHmdCeG+r3oCAjSVLMhb7YvOGr5s=",
-   "pom": "sha256-9Bb6+imfEFZlOB1F3CPLdS6sGXAzy7sOfrP4M0CbrfE="
+  "org/jetbrains/kotlin#compose-compiler-gradle-plugin/2.1.0": {
+   "module": "sha256-hdX/KkCm7FHIhrJPRAUiydowu7jAymY7FD6i2Z0v/aU=",
+   "pom": "sha256-+wtT50BbzpD37CdJdZ72gP69q36SkDJ6IZ7W5nCLuh4="
   },
-  "org/jetbrains/kotlin#compose-compiler-gradle-plugin/2.0.21/gradle85": {
-   "jar": "sha256-aNTHT22g1eErtyVbjW3b2IaPCiSdTf307OcPbT+/XQM="
+  "org/jetbrains/kotlin#compose-compiler-gradle-plugin/2.1.0/gradle85": {
+   "jar": "sha256-zIwJYqry8Yb5Mw3sMrJgfzHBN/IwccyXtfSMM1uRlck="
   },
-  "org/jetbrains/kotlin#kotlin-assignment-compiler-plugin-embeddable/1.9.24": {
-   "jar": "sha256-AoVjJSRkxIYBkX8rbFTRuOQhzcfya/L5zzCIlcgSSgY=",
-   "pom": "sha256-Hzfc9EhcI3qtLk70O40RQJleMTKduiTJ9qa3uEBrg9Q="
+  "org/jetbrains/kotlin#kotlin-assignment-compiler-plugin-embeddable/2.0.21": {
+   "jar": "sha256-VNSBSyF3IXiP2GU5gSMImi/P91FQ17NdjnMKI34my9E=",
+   "pom": "sha256-rIU9chaJ+vEV8RiBCjU2/CcvE1to0CdFOqpW6eY79wc="
   },
   "org/jetbrains/kotlin#kotlin-build-common/2.0.21": {
    "jar": "sha256-cLmHScMJc9O3YhCL37mROSB4swhzCKzTwa0zqg9GIV0=",
    "pom": "sha256-qNP7huk2cgYkCh2+6LMBCteRP+oY+9Rtv2EB+Yvj4V0="
   },
-  "org/jetbrains/kotlin#kotlin-build-statistics/2.0.21": {
-   "jar": "sha256-gBILdN8DYz1veeCIZBMe7jt6dIb2wF0vLtyGg3U8VNo=",
-   "pom": "sha256-/iTcYG/sg+yY3Qi8i7HPmeVAXejpF8URnVoMt++sVZ0="
+  "org/jetbrains/kotlin#kotlin-build-common/2.1.0": {
+   "jar": "sha256-Ol006LHti4DuItVEiMKkJc97aFSBkW1yb/uZlAiNLLk=",
+   "pom": "sha256-DjXCRE1GAU363gdgFreHydUz+YWBCd8eTOZ87U0alsM="
+  },
+  "org/jetbrains/kotlin#kotlin-build-statistics/2.1.0": {
+   "jar": "sha256-MrwDdkU13bwtsfmINlea9rYxyL6mIHGGSrAhRfJ2n7s=",
+   "pom": "sha256-LIxqxM9TTqyrqf9e0/pF2AKdOjGyEengAt/Oefx6Ico="
   },
   "org/jetbrains/kotlin#kotlin-build-tools-api/2.0.21": {
    "jar": "sha256-j8orSvbEzyRWXZp/ZMMXhIlRjQSeEGmB22cY7yLK4Y4=",
    "pom": "sha256-zL2XaTA2Y0gWKVGY5JRFNPr7c9d4+M1NQ588h7CQ9JQ="
   },
+  "org/jetbrains/kotlin#kotlin-build-tools-api/2.1.0": {
+   "jar": "sha256-8UW4FPnAEyjCw2mmuPx3Q0ysAqfWjw4F0N1MraeLusc=",
+   "pom": "sha256-48/I2o3fO70/DKBxg6Uf60iT6Ly4/ugB9LjOBe+UQ6k="
+  },
   "org/jetbrains/kotlin#kotlin-build-tools-impl/2.0.21": {
    "jar": "sha256-um6iTa7URxf1AwcqkcWbDafpyvAAK9DsG+dzKUwSfcs=",
    "pom": "sha256-epPI22tqqFtPyvD0jKcBa5qEzSOWoGUreumt52eaTkE="
   },
-  "org/jetbrains/kotlin#kotlin-compiler-embeddable/1.9.24": {
-   "jar": "sha256-5x/xnmsUGrhakyj9AQlBUxowJUMCa9QkTJWtwgjVAfY=",
-   "pom": "sha256-1w0fiFkkQ/R1eVFUVqTWwxBRztoK0RRGkjrK/kwMldE="
+  "org/jetbrains/kotlin#kotlin-build-tools-impl/2.1.0": {
+   "jar": "sha256-lYgnvDcR/Dw0kfx382epma1Vg1KxorMtGPWRbM4V7Tk=",
+   "pom": "sha256-WO6VNCDFPh6jq4lqrvmWSWC0RMqOCgf3bpUeBcYhAvk="
   },
   "org/jetbrains/kotlin#kotlin-compiler-embeddable/2.0.21": {
    "jar": "sha256-n6jN0d4NzP/hVMmX1CPsa19TzW2Rd+OnepsN4D+xvIE=",
    "pom": "sha256-vUZWpG7EGCUuW8Xhwg6yAp+yqODjzJTu3frH6HyM1bY="
   },
+  "org/jetbrains/kotlin#kotlin-compiler-embeddable/2.1.0": {
+   "jar": "sha256-wbE5pvJRw7mekr76Mmy3XZOgAddMOsYBFVqM2w0lN4M=",
+   "pom": "sha256-AET6RQRvunyoCNmPmJXyWxZRDttTweKCEH2wBtEm1n8="
+  },
   "org/jetbrains/kotlin#kotlin-compiler-runner/2.0.21": {
    "jar": "sha256-COYFvoEGD/YS0K65QFihm8SsmWJcNcRhxsCzAlYOkQQ=",
    "pom": "sha256-+Wdq1JVBFLgc39CR6bW0J7xkkc+pRIRmjWU9TRkCPm0="
   },
-  "org/jetbrains/kotlin#kotlin-compose-compiler-plugin-embeddable/2.0.21": {
-   "jar": "sha256-SaUyw+hjiBeUKVdB+A+/t5QeaLGGPPlMRoXgC01urOA=",
-   "pom": "sha256-CNjXRPVM+aKlZwoS4HP6qjG7F0DSivWD9v7dCAvXw64="
+  "org/jetbrains/kotlin#kotlin-compiler-runner/2.1.0": {
+   "jar": "sha256-kVhyyFES31vAjsJaGvXYai0/grHYRTEO7mK+VQjBNJc=",
+   "pom": "sha256-E60b/OpHeNuDNtML2O3wIjk1RHXyxNMond/7WhgyBdU="
+  },
+  "org/jetbrains/kotlin#kotlin-compose-compiler-plugin-embeddable/2.1.0": {
+   "jar": "sha256-eVY6fQOA9EScl3O2CFQaZ64Q06Nyy1ozVoKqV0h74O8=",
+   "pom": "sha256-U65R+Cq5oPxqmY8TQesL/Qkji+YePm8NlujtGKo2190="
   },
   "org/jetbrains/kotlin#kotlin-daemon-client/2.0.21": {
    "jar": "sha256-Nx6gjk8DaILMjgZP/PZEWZDfREKVuh7GiSjnzCtbwBU=",
    "pom": "sha256-8oY4JGtQVSC/6TXxXz7POeS6VSb6RcjzKsfeejEjdAA="
   },
-  "org/jetbrains/kotlin#kotlin-daemon-embeddable/1.9.24": {
-   "jar": "sha256-F3vIsqQHbcznh4rQ2P0HFjrzF44/qQ7mPU9zO7R7/ck=",
-   "pom": "sha256-T7V/xqxyCVGzIkd0s7sqVFSelj0vTf3GhB6Ex77WKrE="
+  "org/jetbrains/kotlin#kotlin-daemon-client/2.1.0": {
+   "jar": "sha256-F1Hav812tY+Hi5DfamAiQexOTNb+1g4tXCIBxQaEUeM=",
+   "pom": "sha256-Q66+UTV21R9IEpzYXIYNCBPeahzHWRrKfCjlQyz43xs="
   },
   "org/jetbrains/kotlin#kotlin-daemon-embeddable/2.0.21": {
    "jar": "sha256-saCnPFAi+N0FpjjGt2sr1zYYGKHzhg/yZEEzsd0r2wM=",
    "pom": "sha256-jbZ7QN1gJaLtBpKU8sm8+2uW2zFZz+927deEHCZq+/A="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-annotations/2.0.21": {
-   "jar": "sha256-W0cHoy5GfvvhIsMY/2q9yhei/H2Mg/ZgN8mhILbcvC8=",
-   "pom": "sha256-P+CLlUN7C074sWt39hqImzn1xGt+lx1N+63mbUQOodg="
+  "org/jetbrains/kotlin#kotlin-daemon-embeddable/2.1.0": {
+   "jar": "sha256-aqWBvVPDUA44Dku2skB/bSM5EAEvQlNJwu1ajdvinqw=",
+   "pom": "sha256-yFt67Djwo+U80iEmXQgjPZqx8GAJArfT10dU3vhKvxg="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-api/2.0.21": {
-   "jar": "sha256-Uur1LOMDtSneZ6vDusE+TxNZY1dUPfqDHE1y0tYxDlA=",
-   "module": "sha256-z29dNExVVVS/rGQFHq0AhcvUM4Z2uqP8h7UD6eSrvjQ=",
-   "pom": "sha256-gV5yqZ4ZFD1mLSTkYlKlnOdWMC18W9/FlIF9fMexI3g="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-annotations/2.1.0": {
+   "jar": "sha256-1T6X8OE6N9j6mPtEzWfkXTvPi0J4/b4azR3bzMdA90s=",
+   "pom": "sha256-bByoWWlj8c0SlRruUONMR7PApYiT0g8TgkD1eGxo5L8="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-api/2.0.21/gradle85": {
-   "jar": "sha256-Uur1LOMDtSneZ6vDusE+TxNZY1dUPfqDHE1y0tYxDlA="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-api/2.1.0": {
+   "jar": "sha256-vwPWTs/8tm1z/qCZF2jddcvrEZLUfHpIthun98oliFg=",
+   "module": "sha256-mtGWz5pcfYhArZdNaXo6+UmQ7PFt9oHnVakL9Co+pBA=",
+   "pom": "sha256-D/QHPxtldXpqW1zc2Jkbex8bIiuwue4kdxwCL5flmjE="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-idea-proto/2.0.21": {
-   "jar": "sha256-UzVXQrV7qOFvvfCiBDn4s0UnYHHtsUTns9puYL42MYg=",
-   "pom": "sha256-OMyaLLf55K/UOcMQdvgzFThIsfftITMgCDXRtCDfbqs="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-api/2.1.0/gradle85": {
+   "jar": "sha256-vwPWTs/8tm1z/qCZF2jddcvrEZLUfHpIthun98oliFg="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-idea/2.0.21": {
-   "jar": "sha256-wfTqDBkmfx7tR0tUGwdxXEkWes+/AnqKL9B8u8gbjnI=",
-   "module": "sha256-YqcNAg27B4BkexFVGIBHE+Z2BkBa6XoQ2P2jgpOI0Uk=",
-   "pom": "sha256-1GjmNf3dsw9EQEuFixCyfcVm6Z1bVIusEMIjOp7OF74="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-idea-proto/2.1.0": {
+   "jar": "sha256-ltDBaa5+gZGTX3SBRrn2Sh9vJdEhlB4pcU+qqwidqRA=",
+   "pom": "sha256-DsdOPMfHogyk2IYPnSzZZWcOxBmzierQnXEsgdG8YEc="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-model/2.0.21": {
-   "jar": "sha256-lR13mJs1cAljH/HvsSsBYczzKcUpxUalKfih0x+bwDw=",
-   "module": "sha256-6qn9n4b71E/2BwoZfce90ZgPDUHo20myUoA9A6pMVaw=",
-   "pom": "sha256-5RVeYOyr2v1kUmVKaYALyyp37n0fxucH+tOo5p8HTCw="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-idea/2.1.0": {
+   "jar": "sha256-Gn6NQPVJhknnsZleh71zUEh1JUrZytCTuGuBNH6AFRw=",
+   "module": "sha256-yyBoiLM3zFasugC97RGUKwO0YzM/7fJczNdB73Oow+k=",
+   "pom": "sha256-7hIbqjQZtj1fAfKHLm9reT0AdrORt0+AEdq3ltYKA2E="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin/2.0.21": {
-   "module": "sha256-D5iXoGwHo+h9ZHExzDSQofctGuVMEH8T9yJp1TRLCHo=",
-   "pom": "sha256-RenM7OM+TY36mUHMkS81RYIBqdPwQ3IMMket3lf0f/Y="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-model/2.1.0": {
+   "jar": "sha256-MGgyvJlKBh878/G+WSsjlFBXCASZ59wzxSy2njPRkWQ=",
+   "module": "sha256-/bePoVmhEb+c0MCAI7cox3rr3cuVz9xQX5JqkhitxqE=",
+   "pom": "sha256-ez8Lc9ru4xC3NKeisbDiISoNRoTKDV8kzMyB24tQyHU="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin/2.0.21/gradle85": {
-   "jar": "sha256-nfXH/xOx/GislFDKY8UxEYkdb2R73ewPQ5iz5yJb9tk="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin/2.1.0": {
+   "module": "sha256-CoRrUSJdKgRD8AUxbLsTGFkfWFWubpVfeGDCW+6dKxc=",
+   "pom": "sha256-6718tqVgai7vnytHtMHUyXS0SQAVOnyds3+Di8+1Qc8="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugins-bom/2.0.21": {
-   "module": "sha256-8JRUh/5RlZ/fi2oUQXB6Ke1fGsMaIxx/3r4sPd0i/fE=",
-   "pom": "sha256-Z1AT1Mvu4JyIkgriuiRvmfKKeJuHT2NASeAS+j7r9Mg="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin/2.1.0/gradle85": {
+   "jar": "sha256-yq/HEVdjS/eGT0QCb1pj0laIHBzZcRRWMlJmpTuv5yg="
   },
-  "org/jetbrains/kotlin#kotlin-klib-commonizer-api/2.0.21": {
-   "jar": "sha256-R1eJEWW2mPvazo9NpvK8DpiOrvnvNnE1SIZajycGmv0=",
-   "pom": "sha256-Y/6HvSI1sSlAnHIqCbYsIKe3eueQGeIgMSSK9zawPFQ="
+  "org/jetbrains/kotlin#kotlin-gradle-plugins-bom/2.1.0": {
+   "module": "sha256-qBvZrb07p1oFpsOj7YRuDJKlp6xM6DY89gS08sint1w=",
+   "pom": "sha256-khaxmdmHyraARQqscVyqV1cfimeADjbjcCb49FPB/rE="
   },
-  "org/jetbrains/kotlin#kotlin-native-utils/2.0.21": {
-   "jar": "sha256-ResIo5Kfl8SKkpEsliV3nRVAvG8/IS+56UYg0DJrzAA=",
-   "pom": "sha256-ZpB3PnZJ0dD61V0GCaTiHh68mF3Q+iYenG/9OJhnBh0="
+  "org/jetbrains/kotlin#kotlin-klib-commonizer-api/2.1.0": {
+   "jar": "sha256-Bfy0J5ONbiN5qEMLtmE6sv4gidBX4GRTDnIluGTPnjc=",
+   "pom": "sha256-buJhuTk8zWSe857+pzvvLpjkbK7VYiAI3t12nkzYd+s="
+  },
+  "org/jetbrains/kotlin#kotlin-native-utils/2.1.0": {
+   "jar": "sha256-xDlv66bQokq3F0JrNkGOlFt80PUNd8hmUk8mZ2+WhDk=",
+   "pom": "sha256-6NQQ9zbPrKL7J3uY5KJ5bw5UTh4JagBDhce+/OUx7gE="
   },
   "org/jetbrains/kotlin#kotlin-reflect/1.6.10": {
    "jar": "sha256-MnesECrheq0QpVq+x1/1aWyNEJeQOWQ0tJbnUIeFQgM=",
@@ -2983,64 +3127,64 @@
    "jar": "sha256-dHwpJ6Yjtuu3NLRl1qJoYukg3dGCjvQ3Foh8CEmjEx8=",
    "pom": "sha256-WXD72CdKWAyk6I/nhkeMR8i5ufo3TFsK3ekyhFYiX2o="
   },
-  "org/jetbrains/kotlin#kotlin-reflect/1.9.24": {
-   "jar": "sha256-plFmRFu4XvgWzeEnJ5/gAX0rfMQ5s7lyOQ4bc21k6Uw=",
-   "pom": "sha256-CghcMAUb1tSrdlrVoMUXnEE7NfdBjyiDFy+9m6GrzMk="
+  "org/jetbrains/kotlin#kotlin-reflect/2.0.21": {
+   "jar": "sha256-OtL8rQwJ3cCSLeurRETWEhRLe0Zbdai7dYfiDd+v15k=",
+   "pom": "sha256-Aqt66rA8aPQBAwJuXpwnc2DLw2CBilsuNrmjqdjosEk="
   },
-  "org/jetbrains/kotlin#kotlin-sam-with-receiver-compiler-plugin-embeddable/1.9.24": {
-   "jar": "sha256-mbinMB9ylR2d5sJW1cBSMowL/zndEm7/tQ/nhkq3CWM=",
-   "pom": "sha256-XBTVgzip+Vu/dZ2qibp0lC3PoawzFI68tPALrA9kHjg="
-  },
-  "org/jetbrains/kotlin#kotlin-script-runtime/1.9.24": {
-   "jar": "sha256-MUx9MI/nUGVDZbrGFEeAYTyRac89nh2vurkc+AvcNXw=",
-   "pom": "sha256-mGDF58qg5AlxmVCQEtoD01GX/teewKkKUOKPjeh1QE0="
+  "org/jetbrains/kotlin#kotlin-sam-with-receiver-compiler-plugin-embeddable/2.0.21": {
+   "jar": "sha256-x88d6VXfIqFihyImvQZ3yaDItmMKLi1z0R0UfNDFO3M=",
+   "pom": "sha256-cWKsEOFFTpJ2c7FcrQMp2jgvt1jmVPWfy0AHRZ2eyEE="
   },
   "org/jetbrains/kotlin#kotlin-script-runtime/2.0.21": {
    "jar": "sha256-nBEfjQit5FVWYnLVYZIa3CsstrekzO442YKcXjocpqM=",
    "pom": "sha256-lbLpKa+hBxvZUv0Tey5+gdBP4bu4G3V+vtBrIW5aRSQ="
   },
-  "org/jetbrains/kotlin#kotlin-scripting-common/1.9.24": {
-   "jar": "sha256-KqeY6XgokBDYByTdGdn+GQtSQkFIEQT89RjAO8OdTks=",
-   "pom": "sha256-S9rpUqslCWFRsfqERCooGupzwW0dTNVdigLDccqJusQ="
+  "org/jetbrains/kotlin#kotlin-script-runtime/2.1.0": {
+   "jar": "sha256-FaK4IRnp8UXqAoApvTEWZYRkikGRV8IJSMEk+jPUDlA=",
+   "pom": "sha256-8zMvwPXpYvau/gosCNPE16s1sToF2shMS8aRTibtJ80="
   },
   "org/jetbrains/kotlin#kotlin-scripting-common/2.0.21": {
    "jar": "sha256-+H3rKxTQaPmcuhghfYCvhUgcApxzGthwRFjprdnKIPg=",
    "pom": "sha256-hP6ezqjlV+/6iFbJAhMlrWPCHZ0TEh6q6xGZ9qZYZXU="
   },
-  "org/jetbrains/kotlin#kotlin-scripting-compiler-embeddable/1.9.24": {
-   "jar": "sha256-02gR+1yZeXaEH/PQqxnGt96RkomeQIK6Hz/7oH6UBfQ=",
-   "pom": "sha256-FUgOkd8v/sfFfOHgpfFBBltFIrbbyJsv2yk9xsVwwMU="
+  "org/jetbrains/kotlin#kotlin-scripting-common/2.1.0": {
+   "jar": "sha256-0+vhVpnsGn+2w7X6k562uIizJz5sBZfSwuOqoORq+kU=",
+   "pom": "sha256-qysj8Mty7AQsK4CPsYmFp+vnWmWqoAUnlp6UMlxsAGs="
   },
   "org/jetbrains/kotlin#kotlin-scripting-compiler-embeddable/2.0.21": {
    "jar": "sha256-JBPCMP3YzUfrvronPk35TPO0TLPsldLLNUcsk3aMnxw=",
    "pom": "sha256-1Ch6fUD4+Birv3zJhH5/OSeC0Ufb7WqEQORzvE9r8ug="
   },
-  "org/jetbrains/kotlin#kotlin-scripting-compiler-impl-embeddable/1.9.24": {
-   "jar": "sha256-i/2A2RNqKjJhALC3O/saG7NX7d+uDYEiDkYSa4im7no=",
-   "pom": "sha256-Sg6yUXF8Sih6ZBfp/QRBZ4xJatxnAdhasPFi8W0s+4c="
+  "org/jetbrains/kotlin#kotlin-scripting-compiler-embeddable/2.1.0": {
+   "jar": "sha256-sqvG2VnJFa+Soomu0UpTDq8J5IYT8oPaCk6NNEQ0D8M=",
+   "pom": "sha256-y/rs2waTmDq1tq6rXnCBOWn5miOccxxG+PdATAVdcic="
   },
   "org/jetbrains/kotlin#kotlin-scripting-compiler-impl-embeddable/2.0.21": {
    "jar": "sha256-btD6W+slRmiDmJtWQfNoCUeSYLcBRTVQL9OHzmx7qDM=",
    "pom": "sha256-0ysb8kupKaL6MqbjRDIPp7nnvgbON/z3bvOm3ITiNrE="
   },
-  "org/jetbrains/kotlin#kotlin-scripting-jvm/1.9.24": {
-   "jar": "sha256-G9aQBgqUhDl3N0pFds2J10nk7srx+3pYA2/rOuVRxKw=",
-   "pom": "sha256-kkM+M+MLpFvMS/hKxUsX0p8Dlkp2BwYW1sZS3WxhySU="
+  "org/jetbrains/kotlin#kotlin-scripting-compiler-impl-embeddable/2.1.0": {
+   "jar": "sha256-ipAEBgErpe2oklhWJT9yI1RR2zh/DOUO0x1lXJ5cZtY=",
+   "pom": "sha256-i1SasqratJ02m/6PGAb3H/mP+voVcGcq2PeosBsjbHs="
   },
   "org/jetbrains/kotlin#kotlin-scripting-jvm/2.0.21": {
    "jar": "sha256-iEJ/D3pMR4RfoiIdKfbg4NfL5zw+34vKMLTYs6M2p3w=",
    "pom": "sha256-opCFi++0KZc09RtT7ZqUFaKU55um/CE8BMQnzch5nA0="
   },
-  "org/jetbrains/kotlin#kotlin-serialization-compiler-plugin-embeddable/2.0.21": {
-   "jar": "sha256-3v0m28WB8x1QKe5EmZ4QRpLrAw6rrX2TZMI9jwuP2Fk=",
-   "pom": "sha256-0opI/fcJ0wz4lqL3XMbx7aA3L2r+MYdCDPigSrJCb/w="
+  "org/jetbrains/kotlin#kotlin-scripting-jvm/2.1.0": {
+   "jar": "sha256-xaIbbQfvZ3lwsyj56/8RUoIoXmLIX6GGboTk1746RKM=",
+   "pom": "sha256-8N08HIqLHcJYtWZmii29d37ZrUjMr6YOwXUkgLVNNHo="
+  },
+  "org/jetbrains/kotlin#kotlin-serialization-compiler-plugin-embeddable/2.1.0": {
+   "jar": "sha256-xgMvL4eprornrTAZh74XMsbKz6y2Driad0CP5bLef8U=",
+   "pom": "sha256-hBXtj1vccUgq1gTpvhTJhO7A95R+F1a0RT0cimZDoCw="
   },
-  "org/jetbrains/kotlin#kotlin-serialization/2.0.21": {
-   "module": "sha256-HXUsci8E/La3an9mSgXqFQAuEO1c/30pBJtd5ZfxID8=",
-   "pom": "sha256-Ju6iFEnSY66HScTjq7enkNl1ubpRP2jVSMzFCOFfUkI="
+  "org/jetbrains/kotlin#kotlin-serialization/2.1.0": {
+   "module": "sha256-p6PLJcCt5N311mXXiZTmkzoF5KZeyyzDQ3q9aVzsgy4=",
+   "pom": "sha256-XeeV28KrGyAGQtSyxW6Tdltp7c4n/ZA7ODo35Jsaoo8="
   },
-  "org/jetbrains/kotlin#kotlin-serialization/2.0.21/gradle85": {
-   "jar": "sha256-wd9+ggYbMC3WH0hoOT54Uy/qeKprY7eBmybK9sJHRME="
+  "org/jetbrains/kotlin#kotlin-serialization/2.1.0/gradle85": {
+   "jar": "sha256-Dw5Y8c/Oa+8JwolKdIIRhoWNY/sORIw6JER5PZcjO70="
   },
   "org/jetbrains/kotlin#kotlin-stdlib-common/1.6.10": {
    "pom": "sha256-91ryF83Y3Z4HseDgGAhKMgkqCRo5C3P+qmV+xE5c8JQ="
@@ -3049,14 +3193,14 @@
    "jar": "sha256-KDJ0IEvXwCB4nsRvj45yr0JE1/VQszkqV+XKAGrXqiw=",
    "pom": "sha256-NmDTanD+s6vknxG5BjPkHTYnNXbwcbDhCdqbOg3wgqU="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib-common/1.9.24": {
-   "module": "sha256-6Y6oxE+zaCDQG7iwAxaOI6IhtAHLQyVtcjo/C3fWFsI=",
-   "pom": "sha256-XZfiDNWGLoR6aYF1uTno3Fxr11vtmZ1vPU6ghIESFsA="
-  },
   "org/jetbrains/kotlin#kotlin-stdlib-common/2.0.21": {
    "module": "sha256-b134r2M2AKa5z7D8x2SvPVEZ83Zndne5G2rugWsdMKs=",
    "pom": "sha256-X0As+413MZW5ZwUBJMnom1+EsXJGThiUkpeJv1xMLyk="
   },
+  "org/jetbrains/kotlin#kotlin-stdlib-common/2.1.0": {
+   "module": "sha256-K5pa54X4UTqT+M7D9uXgf4sXZvhJezpIfzRBolHWdWM=",
+   "pom": "sha256-Sp2nqeUpW9VC1YY8rgNfevnKEB8iXEoIkcPS343CqA0="
+  },
   "org/jetbrains/kotlin#kotlin-stdlib-jdk7/1.3.72": {
    "pom": "sha256-nVoT2avDNEXhNm0livCnfkLwGUWs73wJF7nVOYVOL84="
   },
@@ -3110,11 +3254,6 @@
    "module": "sha256-UZUZOzfc2touHAqw1RLEIrKtdq81V4Q6G5w0gPTnHQ4=",
    "pom": "sha256-wm0n8mcQrUDiPu2f/gpkuFkejBPSI8ypDFk+5j87KKs="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib/1.9.24": {
-   "jar": "sha256-hYuQJpbanPWFq52Y/8HCcSJpgoNU3+kQfjcRsISjZGg=",
-   "module": "sha256-8uKmVztbUmXEEtXFgfv46gDGKxC5yS1WdMnpfy8zNbM=",
-   "pom": "sha256-uc6tTCIt7pDHT28BPTFqnlD4EaApMxPDNRrssvfM7V8="
-  },
   "org/jetbrains/kotlin#kotlin-stdlib/2.0.20": {
    "module": "sha256-3AUdwExqGW8tBtDTya8zufErybT+E5rhKQFAUII2tns=",
    "pom": "sha256-Cu6WIJHn3QKIzDykz0qSjFYgcUYCEb+PQXkAkwbmGf4="
@@ -3124,41 +3263,50 @@
    "module": "sha256-gf1tGBASSH7jJG7/TiustktYxG5bWqcpcaTd8b0VQe0=",
    "pom": "sha256-/LraTNLp85ZYKTVw72E3UjMdtp/R2tHKuqYFSEA+F9o="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib/2.0.21/all": {
-   "jar": "sha256-UP+t6yC00kVqUmWVpPep6FiJaCcVBz5s26Gx2A461Fg="
+  "org/jetbrains/kotlin#kotlin-stdlib/2.1.0": {
+   "jar": "sha256-1vkbew8wbMopn+x0+3w05IdNb17FuSWgtN4hkB4RnD8=",
+   "module": "sha256-3PvI6L8yzWen763ZHTEVK86YcJEdbsUIePT9tuA+cOI=",
+   "pom": "sha256-E05IwXeWwcECfsvmyfHHXHkvU1mHq4nh4d2kP4w2b14="
   },
-  "org/jetbrains/kotlin#kotlin-tooling-core/2.0.21": {
-   "jar": "sha256-W28UhUj+ngdN9R9CJTREM78DdaxbOf/NPXvX1/YC1ik=",
-   "pom": "sha256-MiVe/o/PESl703OozHf4sYXXOYTpGxieeRZlKb36XVo="
+  "org/jetbrains/kotlin#kotlin-stdlib/2.1.0/all": {
+   "jar": "sha256-p0EvZtcbzSchw5gweXL7tflAn5RWQ+7gXRCAsomjOcs="
   },
-  "org/jetbrains/kotlin#kotlin-util-io/2.0.21": {
-   "jar": "sha256-Dv7kwg8+f5ErMceWxOR/nRTqaIA+x+1OXU8kJY46ph4=",
-   "pom": "sha256-4gD5F2fbCFJsjZSt3OB7kPNCVBSwTs/XzPjkHJ8QmKA="
+  "org/jetbrains/kotlin#kotlin-tooling-core/2.1.0": {
+   "jar": "sha256-QXbGEgmMuS3zikhf+LEKqiSrtAD2ENSPUIiusHyAAsg=",
+   "pom": "sha256-paTp9UpBPNssHRQMNJtVn2hLDaiwIWoKVkUgbz/Fga8="
   },
-  "org/jetbrains/kotlin#kotlin-util-klib/2.0.21": {
-   "jar": "sha256-oTtziWVUtI5L702KRjDqfpQBSaxMrcysBpFGORRlSeo=",
-   "pom": "sha256-724nWZiUO5b1imSWQIUyDxAxdNYJ7GakqUnmASPHmPU="
+  "org/jetbrains/kotlin#kotlin-util-io/2.1.0": {
+   "jar": "sha256-ABpQ2z2gqJqVTbYV/LDj9KgaU0HUBwYOqIyTVvEPI+E=",
+   "pom": "sha256-7FVyA9kkijcB4WZaJWzx6RaRcz2V/fLxjznoqOyTx6E="
   },
-  "org/jetbrains/kotlin/android#org.jetbrains.kotlin.android.gradle.plugin/2.0.21": {
-   "pom": "sha256-Yf+ockTHIjCtz8MiedShzEFxLCvF61CXG2MO2IDeSF8="
+  "org/jetbrains/kotlin#kotlin-util-klib-metadata/2.1.0": {
+   "jar": "sha256-GopYl0Ey2/CBkzNqRck1B0mhr0iWZ6GZ2j67OohJkH0=",
+   "pom": "sha256-4ykyJXbcHKjL4go6/k/R9XJNo7lTSbVTjNA7GE/5ccI="
   },
-  "org/jetbrains/kotlin/jvm#org.jetbrains.kotlin.jvm.gradle.plugin/2.0.21": {
-   "pom": "sha256-qUIL3zmifFDNZ/njC5vSJk/P4Yaq8iHrw8t5VZ8iIEw="
+  "org/jetbrains/kotlin#kotlin-util-klib/2.1.0": {
+   "jar": "sha256-YmCjDodqFi2CaPqv9qotRR57ugCKA1IgdXkqTnGmHCk=",
+   "pom": "sha256-nr+7xzE39NGYg9+QklWtv8bRPY+n7J70cGajtojJbNw="
   },
-  "org/jetbrains/kotlin/kapt#org.jetbrains.kotlin.kapt.gradle.plugin/2.0.21": {
-   "pom": "sha256-K2hwNmz5nvZS5bVbw7kDfxwS3rMy3GauAgKn/CI2WLk="
+  "org/jetbrains/kotlin/android#org.jetbrains.kotlin.android.gradle.plugin/2.1.0": {
+   "pom": "sha256-Cx1+m3v51puRxrGHtV0d/A69iWVn79G/4rQeSM85EDo="
   },
-  "org/jetbrains/kotlin/multiplatform#org.jetbrains.kotlin.multiplatform.gradle.plugin/2.0.21": {
-   "pom": "sha256-0+fOgZ7Wkw4mf8bW9uQ/NYX66BNTJTdaUy3CSeuM5Kk="
+  "org/jetbrains/kotlin/jvm#org.jetbrains.kotlin.jvm.gradle.plugin/2.1.0": {
+   "pom": "sha256-GmMFQT4RFy8kcc/9rZcHWLeY6xcxhcMkzhcCtOZF+Sc="
   },
-  "org/jetbrains/kotlin/plugin/compose#org.jetbrains.kotlin.plugin.compose.gradle.plugin/2.0.21": {
-   "pom": "sha256-unqwb198FjgzO/+AScoZX9YY02+UtM0jJeIh4qruOB4="
+  "org/jetbrains/kotlin/kapt#org.jetbrains.kotlin.kapt.gradle.plugin/2.1.0": {
+   "pom": "sha256-JsaeW1s8ScdI8UdV4rwE+aOw+gtbFWQF4L/uzpU8AnE="
   },
-  "org/jetbrains/kotlin/plugin/parcelize#org.jetbrains.kotlin.plugin.parcelize.gradle.plugin/2.0.21": {
-   "pom": "sha256-WlFqKbXkklcrjyCq65qyEnkyzSFiQJC8Ur5bjZ0yLnI="
+  "org/jetbrains/kotlin/multiplatform#org.jetbrains.kotlin.multiplatform.gradle.plugin/2.1.0": {
+   "pom": "sha256-ow8mmGLeBOnYYIL4TSv6liuZ0Pzpr33DphkWYPYMEXA="
   },
-  "org/jetbrains/kotlin/plugin/serialization#org.jetbrains.kotlin.plugin.serialization.gradle.plugin/2.0.21": {
-   "pom": "sha256-qWzO0nL6L6tLdB40cgtedO9RS0QRFSMD7fnBJ5V6R6o="
+  "org/jetbrains/kotlin/plugin/compose#org.jetbrains.kotlin.plugin.compose.gradle.plugin/2.1.0": {
+   "pom": "sha256-2zveJt4+p0MwhhY2RKV1DigKFUCZDjDxrpn+gPLV8WA="
+  },
+  "org/jetbrains/kotlin/plugin/parcelize#org.jetbrains.kotlin.plugin.parcelize.gradle.plugin/2.1.0": {
+   "pom": "sha256-m/mbezJLKbGWvDbc3Pg4zSMP9TvBX1H0hM4fjJW88A4="
+  },
+  "org/jetbrains/kotlin/plugin/serialization#org.jetbrains.kotlin.plugin.serialization.gradle.plugin/2.1.0": {
+   "pom": "sha256-BbmQ0B0zwvTMhinGVQ0QzLA8G4kjF8xkn3iU+sMkDP4="
   },
   "org/jetbrains/kotlinx#atomicfu-jvm/0.23.2": {
    "jar": "sha256-EB/0P/Vj/KFnr1remMO2m/VpAQ6rdFATuE2JVQNNOzw=",
@@ -3184,9 +3332,12 @@
    "module": "sha256-mO+84WKQhF+zCN6UK5GjA4ZYuhUzoNL3eIO5bsqRQAI=",
    "pom": "sha256-3IVbPjOh9u/AP72/DZlRG3Swh+lplfAEUfvyyJrgpHc="
   },
-  "org/jetbrains/kotlinx#kotlinx-coroutines-android/1.9.0": {
-   "module": "sha256-ffHgTXfwzEEYkNmZqUSbDjvNTxWaRsMGCxECBMpgfUM=",
-   "pom": "sha256-voYCDNW5O4poykMYWgSbmwuqNF/Rvh/aoBT9rvktbnw="
+  "org/jetbrains/kotlinx#kotlinx-coroutines-android/1.10.0": {
+   "module": "sha256-yjbN/LU7sgDoM6cMuMoI9YdkdQrn4AipiJRbns1dk54=",
+   "pom": "sha256-K4OvqqmvJNoiSTdIgIaKO0s942JU+P3y5HEtKwexUHA="
+  },
+  "org/jetbrains/kotlinx#kotlinx-coroutines-bom/1.10.0": {
+   "pom": "sha256-dbMLAYZs+ZkcJGKMo7cpxDffNQbNECmW9ZG4MYxBAS8="
   },
   "org/jetbrains/kotlinx#kotlinx-coroutines-bom/1.6.4": {
    "pom": "sha256-qyYUhV+6ZqqKQlFNvj1aiEMV/+HtY/WTLnEKgAYkXOE="
@@ -3194,34 +3345,38 @@
   "org/jetbrains/kotlinx#kotlinx-coroutines-bom/1.9.0": {
    "pom": "sha256-vqVRHpAB8sWTq1CA3xMbIZq14ghcxZec5YPqzUlG/Xg="
   },
+  "org/jetbrains/kotlinx#kotlinx-coroutines-core-jvm/1.10.0": {
+   "jar": "sha256-dfY6CZPfpiah7GVAQvffwDjrB0Wp2d0Xhjvc+fIsQpo=",
+   "module": "sha256-AlPMU9U11TqEYy8swiPJwc2PmrVh3G5mzZqoYYP4roQ=",
+   "pom": "sha256-5805hUsie4kbV3cnIhuFJI9lkmO6VbtjBSYGT4ny9Go="
+  },
   "org/jetbrains/kotlinx#kotlinx-coroutines-core-jvm/1.6.4": {
    "jar": "sha256-wkyLsnuzIMSpOHFQGn5eDGFgdjiQexl672dVE9TIIL4=",
    "module": "sha256-DZTIpBSD58Jwfr1pPhsTV6hBUpmM6FVQ67xUykMho6c=",
    "pom": "sha256-Cdlg+FkikDwuUuEmsX6fpQILQlxGnsYZRLPAGDVUciQ="
   },
-  "org/jetbrains/kotlinx#kotlinx-coroutines-core-jvm/1.9.0": {
-   "jar": "sha256-rYnCiSI15nDyItgZyz2BGIFDyxmgW1nfmImuQmn1xwo=",
-   "module": "sha256-syGomeQNPONFcHqiz9qZg60NzGn+p0qbi/kGoWwc+Kk=",
-   "pom": "sha256-GcSImUGzqgmL1XzGTwL5razGVNVxoSqVbeS1uxSMZJk="
+  "org/jetbrains/kotlinx#kotlinx-coroutines-core/1.10.0": {
+   "jar": "sha256-TDSRGwGtPQNl4E0PH5891AHOdxM/KZyHhqNQ1wavKho=",
+   "module": "sha256-qyXrKTzuCr8c2NTpGRVJHKCOSPnwAhuS3Su0RgkyQeg=",
+   "pom": "sha256-zitzh9AwauefT2VSNlECa1qf5irNzR7+9bpcwF34BCQ="
   },
-  "org/jetbrains/kotlinx#kotlinx-coroutines-core/1.9.0": {
-   "jar": "sha256-cInDPBRYZQIHYNPbyl5GNBM8w91/65Jugw9t5u3iisY=",
-   "module": "sha256-rVNANKlTtOEsvuuHTGat+LHKFN8V/g0uZUeqNOht/so=",
-   "pom": "sha256-dw8nk9BeKwJ7nHmZOOwdLU7xQc5YGceAwyw5lcrbCkc="
+  "org/jetbrains/kotlinx#kotlinx-coroutines-play-services/1.10.0": {
+   "module": "sha256-p1rr0Z0ZNpCPWp3zVTYnc9NvMWIZ+ZP5eTslv4aQQAQ=",
+   "pom": "sha256-q6TFhwsQh9whJeLqmj5XC33JEL+JNu+FIXTWGGY8OOo="
   },
-  "org/jetbrains/kotlinx#kotlinx-coroutines-play-services/1.9.0": {
-   "module": "sha256-k9zumoMaL53NqVKLqyjXJOFeigv+xBlO+B1Ox+cwH/I=",
-   "pom": "sha256-BMklOqqrM6EDRGL//unXOkNiKpSBh/gDSLpcuXqydLE="
+  "org/jetbrains/kotlinx#kotlinx-coroutines-slf4j/1.10.0": {
+   "jar": "sha256-oJ5/gJV2VPK/j7i6J2fw862HkbHY4ckqyRw15ch2dwo=",
+   "module": "sha256-baJlmOzQL4emWGYq5lzaLbisZ0ydhxyd53bOFC5Ata4=",
+   "pom": "sha256-pg/d3T7mExBLMYe2WvGZDQAx8QIZ/j0EaAH2LN6rrIs="
   },
   "org/jetbrains/kotlinx#kotlinx-coroutines-slf4j/1.9.0": {
-   "jar": "sha256-hCh6m9dNy+ad6MFwGQsVWhHrtJqJ6U4DaslPx4MecyU=",
    "module": "sha256-ki7Xf8+ELN0KiwAi3bcPQdynPhc/WU5r/VkrTQONY64=",
    "pom": "sha256-LSRGR7/SJOKyCV/J6RqLGoUCwIpbaU0O1tCHdNmVsLE="
   },
-  "org/jetbrains/kotlinx#kotlinx-coroutines-swing/1.9.0": {
-   "jar": "sha256-zlBtgvNkJlGjn8cG89KSjYRncqZMkudJ8BjX8PIWgm8=",
-   "module": "sha256-awTD1eexpL/igT/DA5OTxP5d2n8D111wPKI++3neecc=",
-   "pom": "sha256-wRf4LkrMgiuoBZtKB7svNTauc5afMybTOdinYEtnZLI="
+  "org/jetbrains/kotlinx#kotlinx-coroutines-swing/1.10.0": {
+   "jar": "sha256-vXRYfM5sXTpC5ttkzW0dXz6z2HbpP/UlQa1lD3/yeTc=",
+   "module": "sha256-HTHnHSkD3Q/GR18R9lfhMtflG4g44EN8U+nLtKjbzkk=",
+   "pom": "sha256-z3wzqf2jEfhmKRFYMRzhW/lRnswpbRHBaPfrrep2S3k="
   },
   "org/jetbrains/kotlinx#kotlinx-datetime-jvm/0.6.1": {
    "jar": "sha256-vJSw/LRGR0LwLPVKPo2557FBoaBSyo3a9mKmCv+iFTA=",
@@ -3324,23 +3479,23 @@
    "module": "sha256-Mes2Fe5po0XkuEjgxBiDLAvNX8hGCk3gZsGG9Ss3oRA=",
    "pom": "sha256-PIUWIFu9DIjtNXCwnGS+f7WvEMGapgJFBu/Su7WSrMk="
   },
-  "org/jetbrains/skiko#skiko-awt-runtime-linux-x64/0.8.15": {
-   "jar": "sha256-L72ZRbh+1QE5HTE+jK396wDXXKsyhiIgzOs4Uuv/3Hc=",
-   "pom": "sha256-Nfg93UsA2fZYuezotPCaYkwrwPbGNGgtxS6a5FyNHQQ="
+  "org/jetbrains/skiko#skiko-awt-runtime-linux-x64/0.8.18": {
+   "jar": "sha256-jWPZLGbPlPtqixUoCQA51zQfoopQbx3xEytbS7St/dI=",
+   "pom": "sha256-/5OJLge2yN5cvikxonTv47vhrW5MHkiMhrbOU6zlwHk="
   },
   "org/jetbrains/skiko#skiko-awt-runtime-macos-arm64/0.8.15": {
    "jar": "sha256-FoepnFtMLNiavGVlVmidzgGkaBKSqTzu9KnEl+nhQNk=",
    "pom": "sha256-e4KThaZFcZwANJjph1MCGfssKV7TwosVbio3nQxf/NQ="
   },
-  "org/jetbrains/skiko#skiko-awt/0.8.15": {
-   "jar": "sha256-LW7+mI+NOlfmP8+SPzQ5zau4iUfjUfl9BuybKmqH//A=",
-   "module": "sha256-1I2dg0p9yC6vpxX0nxLI+uKg35vEPqw3RJi/EdFrECU=",
-   "pom": "sha256-xQrhdS0Nw7A5Jy3oeEfR30wkFQgnSwvSyhje6g0xmqk="
+  "org/jetbrains/skiko#skiko-awt/0.8.18": {
+   "jar": "sha256-Y39d4aII8TaKxRtaKGpIJ87IKM1i3aMy3DQAuFQ+JD0=",
+   "module": "sha256-x9JON+j/js4Y7OdEg0Fxcnor1L7z6/hZBlN1in0Bbmo=",
+   "pom": "sha256-yrIp0lDLlzYK12MgQfCHFksKR+d75huz9VRaLWtAlJ8="
   },
-  "org/jetbrains/skiko#skiko/0.8.15": {
-   "jar": "sha256-zg8S3B899pj1wbh8STiLilcqJTJG/sPKbpbBPgzsac8=",
-   "module": "sha256-FJfBfhQjynmAvWBJk0ZxUhJjz7qWY2JDyAICxMBcDNg=",
-   "pom": "sha256-oKEV3hpofFJYNXqqSdSFq7kRfLUVLC7jA5/sqFArzOY="
+  "org/jetbrains/skiko#skiko/0.8.18": {
+   "jar": "sha256-ks3ErSZP3c72Szee0JY2IWTN1d5dNFzul09ow5n8iP8=",
+   "module": "sha256-qbGDSU+EVPtX7B//+UyyqL7u3aG3PSjbbrS4+NwKU8s=",
+   "pom": "sha256-ac1xXT+/dr0QV571/D69q1RfiwxFm6iWzcbeoMETzAw="
   },
   "org/jgrapht#jgrapht-core/1.5.2": {
    "jar": "sha256-36WW6fDQg48bXoHdDNYOOnbCwpCsJaCgKf/eWM9eTBQ=",
@@ -3482,13 +3637,13 @@
    "jar": "sha256-He4EgQctGckptiPhVeFNL2CF3AEVKaCg2+/ITPVx2GU=",
    "pom": "sha256-zO1GcXX0JXgz9ssHUQ/5ezx1oG4aWNiCo515hT1RxgI="
   },
+  "org/slf4j#slf4j-api/1.7.25": {
+   "pom": "sha256-fNnXoLXZPf1GGhSIkbQ1Cc9AOpx/n7SQYNNVTfHIHh4="
+  },
   "org/slf4j#slf4j-api/1.7.30": {
    "jar": "sha256-zboHlk0btAoHYUhcax6ML4/Z6x0ZxTkorA1/lRAQXFc=",
    "pom": "sha256-fgdHdR6bZ+Gdy1IG8E6iLMA9JQxCJCZALq3QNRPywxQ="
   },
-  "org/slf4j#slf4j-api/1.7.36": {
-   "pom": "sha256-+wRqnCKUN5KLsRwtJ8i113PriiXmDL0lPZhSEN7cJoQ="
-  },
   "org/slf4j#slf4j-api/2.0.16": {
    "jar": "sha256-oSV43eG6AL2bgW04iguHmSjQC6s8g8JA9wE79BlsV5o=",
    "pom": "sha256-saAPWxxNvmK4BdZdI5Eab3cGOInXyx6G/oOJ1hkEc/c="
@@ -3496,12 +3651,12 @@
   "org/slf4j#slf4j-bom/2.0.16": {
    "pom": "sha256-BWYEjsglzfKHWGIK9k2eFK44qc2HSN1vr6bfSkGUwnk="
   },
+  "org/slf4j#slf4j-parent/1.7.25": {
+   "pom": "sha256-GPXFISDbA26I1hNviDnIMtB0vdqVx1bG9CkknS21SsY="
+  },
   "org/slf4j#slf4j-parent/1.7.30": {
    "pom": "sha256-EWR5VuSKDFv7OsM/bafoPzQQAraFfv0zWlBbaHvjS3U="
   },
-  "org/slf4j#slf4j-parent/1.7.36": {
-   "pom": "sha256-uziNN/vN083mTDzt4hg4aTIY3EUfBAQMXfNgp47X6BI="
-  },
   "org/slf4j#slf4j-parent/2.0.16": {
    "pom": "sha256-CaC0zIFNcnRhbJsW1MD9mq8ezIEzNN5RMeVHJxsZguU="
   },
