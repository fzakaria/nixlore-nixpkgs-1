From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages: Plasma 6.3.0 -> 6.3.1
Date: Tue, 18 Feb 2025 15:35:17 +0000
Message-ID: <383133.patch.613a39c66e9e@nixpkgs.nixlore.dev>
In-Reply-To: <383133@nixpkgs.nixlore.dev>
References: <383133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383133/commits/613a39c66e9e3ad85d50a7ca2ea052f70475f356
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/generated/sources/plasma.json        | 402 +++++++++---------
 pkgs/kde/plasma/kwin/default.nix              |   7 -
 pkgs/kde/plasma/plasma-desktop/default.nix    |   5 +
 .../kde/plasma/plasma-desktop/fix-build.patch | 107 +++++
 4 files changed, 313 insertions(+), 208 deletions(-)
 create mode 100644 pkgs/kde/plasma/plasma-desktop/fix-build.patch

diff --git a/pkgs/kde/generated/sources/plasma.json b/pkgs/kde/generated/sources/plasma.json
index 4fcd394c04a1..9b10cdc176d1 100644
--- a/pkgs/kde/generated/sources/plasma.json
+++ b/pkgs/kde/generated/sources/plasma.json
@@ -1,337 +1,337 @@
 {
   "bluedevil": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/plasma/6.3.0/bluedevil-6.3.0.tar.xz",
-    "hash": "sha256-uqgVjWesGDHzIwx828RAw9Vt6BRwg8gZUv2i2azssoQ="
+    "version": "6.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.1/bluedevil-6.3.1.tar.xz",
+    "hash": "sha256-qRNYzGSs6s6Sc8KTnOMlyROu7f6Jb1NYHJ7ECHJY/6s="
   },
   "breeze": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/plasma/6.3.0/breeze-6.3.0.tar.xz",
-    "hash": "sha256-e7UN1mLjXf2u7JWPrUIU5sPBRISRmrEqVFoRCfvgiZU="
+    "version": "6.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.1/breeze-6.3.1.tar.xz",
+    "hash": "sha256-LHP1WTyXZh/CX7GveqApzbv5N0y4QrA2tVPAvMSZlRw="
   },
   "breeze-grub": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/plasma/6.3.0/breeze-grub-6.3.0.tar.xz",
-    "hash": "sha256-sQCf31ZSG9KEAnRjnM5AXRDiDldJKrYrWSuBWmGFvhw="
+    "version": "6.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.1/breeze-grub-6.3.1.tar.xz",
+    "hash": "sha256-coKBDmb3kZouawD3JVqke8l1ObzY8Jmj+IYhxbBqA/s="
   },
   "breeze-gtk": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/plasma/6.3.0/breeze-gtk-6.3.0.tar.xz",
-    "hash": "sha256-Jrd9zu3h8mh99jZlxLoODnnbyarO/HSFhQL4Fu0yZfg="
+    "version": "6.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.1/breeze-gtk-6.3.1.tar.xz",
+    "hash": "sha256-QMpeQYixJ6p2L8SXKicHQcMvbOsYScQd9WkrjE4qJ6U="
   },
   "breeze-plymouth": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/plasma/6.3.0/breeze-plymouth-6.3.0.tar.xz",
-    "hash": "sha256-BYlAsh647wIQ3RHMsOwfjiDBe2jOi404vE7qImBQBII="
+    "version": "6.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.1/breeze-plymouth-6.3.1.tar.xz",
+    "hash": "sha256-Gd4ZnckVgpspWoN9FD92Y4VUgh/GYm+vmUHAEWDXTg4="
   },
   "discover": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/plasma/6.3.0/discover-6.3.0.tar.xz",
-    "hash": "sha256-v1kqF0opluIQgfK+wGjb7umrlF3w7s8tRlvkSOAj6ps="
+    "version": "6.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.1/discover-6.3.1.tar.xz",
+    "hash": "sha256-RKgnKj/JEiaNiyRh/tbnGT4OZtJ4WO1bus0LjlMZpxg="
   },
   "drkonqi": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/plasma/6.3.0/drkonqi-6.3.0.tar.xz",
-    "hash": "sha256-ZSu8VecEccp6zxONgKI3/PXhB+QNKssOx58DqtUAlIk="
+    "version": "6.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.1/drkonqi-6.3.1.tar.xz",
+    "hash": "sha256-01sur6jzbogJxHrMlh4b5PhTSLZVF4wkzXLckSbWj5c="
   },
   "flatpak-kcm": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/plasma/6.3.0/flatpak-kcm-6.3.0.tar.xz",
-    "hash": "sha256-9XmPHQzO6bUCicy0EHFdNf7N5f0a181ITJGPFJxtUSE="
+    "version": "6.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.1/flatpak-kcm-6.3.1.tar.xz",
+    "hash": "sha256-zmVSFjhLPODKYh/xz7gUe3TMv7r+cwZOYHwU08aSSYU="
   },
   "kactivitymanagerd": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/plasma/6.3.0/kactivitymanagerd-6.3.0.tar.xz",
-    "hash": "sha256-Il9k5WjlWePm7I6aBS2E+zxVfhbp1PgbVnGZCBGnVe4="
+    "version": "6.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.1/kactivitymanagerd-6.3.1.tar.xz",
+    "hash": "sha256-tDX7BE9mZIt8l2l5y7jeFWf846UR6E1hJ20WNxGc3qQ="
   },
   "kde-cli-tools": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/plasma/6.3.0/kde-cli-tools-6.3.0.tar.xz",
-    "hash": "sha256-zMvNc38fQz8u6xfuHjuMwQtnOhO2hbwNYKORl4/Jezs="
+    "version": "6.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.1/kde-cli-tools-6.3.1.tar.xz",
+    "hash": "sha256-MvjUlbbKSwmNIoXpRyEcAZXuVTsYfeeSyirUoLA8upA="
   },
   "kde-gtk-config": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/plasma/6.3.0/kde-gtk-config-6.3.0.tar.xz",
-    "hash": "sha256-9SkQ8j7zamMDfkASSozxU2JygK45s/ijHtHy20iHmE8="
+    "version": "6.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.1/kde-gtk-config-6.3.1.tar.xz",
+    "hash": "sha256-45cnMqaWl2csiTPeoh/cMohbKKRwcbvP2HkScNWC1io="
   },
   "kdecoration": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/plasma/6.3.0/kdecoration-6.3.0.tar.xz",
-    "hash": "sha256-dPf0r8oQoKN5FSM8gAM82zMqf59Fr8ZNDDjGCrotXdM="
+    "version": "6.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.1/kdecoration-6.3.1.tar.xz",
+    "hash": "sha256-Ct+xvI7dkHqLOdiQjd9May0WvAMdMFsYw74QQZJiHUg="
   },
   "kdeplasma-addons": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/plasma/6.3.0/kdeplasma-addons-6.3.0.tar.xz",
-    "hash": "sha256-WZnR7hIK9Wc+cM8X8wMM5JK8zOeZfNTJLcBB+hgQmbk="
+    "version": "6.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.1/kdeplasma-addons-6.3.1.tar.xz",
+    "hash": "sha256-aWzrQArHNGazMpcepOcPwLkT1w8YlDECiuS9HbIBBYo="
   },
   "kgamma": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/plasma/6.3.0/kgamma-6.3.0.tar.xz",
-    "hash": "sha256-yxNocFCZ9vbwmwjT+IVgHR9HkHSaK7xM6XdXTUTxcQI="
+    "version": "6.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.1/kgamma-6.3.1.tar.xz",
+    "hash": "sha256-Tcj6WvP0ANV2HRMzycebZqJQdgF2TE3mSqe8XhOcDHQ="
   },
   "kglobalacceld": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/plasma/6.3.0/kglobalacceld-6.3.0.tar.xz",
-    "hash": "sha256-YSSYgpexkQhGtK8qApAraSM5g4NENBL0G5XMiL8N4LM="
+    "version": "6.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.1/kglobalacceld-6.3.1.tar.xz",
+    "hash": "sha256-3cy7KJyr1on6srWuyxQ+kg+Xw6RE+A8/nEDbmb1GcYo="
   },
   "kinfocenter": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/plasma/6.3.0/kinfocenter-6.3.0.tar.xz",
-    "hash": "sha256-IPtgc2bRZjkNwYvsqPkyGBOSQwWgrf7pH3leTgXq0xE="
+    "version": "6.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.1/kinfocenter-6.3.1.tar.xz",
+    "hash": "sha256-g3C63bXjiXacZRA9cQWs+tFaE7wSyY/jUakTJk/4WHw="
   },
   "kmenuedit": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/plasma/6.3.0/kmenuedit-6.3.0.tar.xz",
-    "hash": "sha256-9oK736Q25leu7LRh+doF1w5dbNsCNt/bcWNdMHcXRWM="
+    "version": "6.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.1/kmenuedit-6.3.1.tar.xz",
+    "hash": "sha256-tOmL2pdwj267LqBqDLrmAC/JGLlLVYDNrb8DTmuvGfE="
   },
   "kpipewire": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/plasma/6.3.0/kpipewire-6.3.0.tar.xz",
-    "hash": "sha256-N38NIPvx84BzE28XtZlcg+XH+oClCJZtVp41xPGA3yo="
+    "version": "6.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.1/kpipewire-6.3.1.tar.xz",
+    "hash": "sha256-L0I5TMQBg8GTxFFaFXLMg6ThUMdQwOOQJNSoV/eD2No="
   },
   "krdp": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/plasma/6.3.0/krdp-6.3.0.tar.xz",
-    "hash": "sha256-HpdFCwXazBteJamcSRVsQaGYZvsvGW7KHR4nWlfXJFA="
+    "version": "6.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.1/krdp-6.3.1.tar.xz",
+    "hash": "sha256-DCDM8OpX/Z4n1CiMvAX0BvT2TQ3mSQ1NrVerF3qpjbE="
   },
   "kscreen": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/plasma/6.3.0/kscreen-6.3.0.tar.xz",
-    "hash": "sha256-Vtngpgfy+3mDEeFx32eykJZBf1BkLfhxCTflCvTR1/U="
+    "version": "6.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.1/kscreen-6.3.1.tar.xz",
+    "hash": "sha256-sHz48SuraNNvu1YS9ePP/cnpqWZFSxxHt7N/t7zwQLI="
   },
   "kscreenlocker": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/plasma/6.3.0/kscreenlocker-6.3.0.tar.xz",
-    "hash": "sha256-rYa6DX3IdUql3YCXqyUojN+qRMAeMaEIE6tNDWmH9l4="
+    "version": "6.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.1/kscreenlocker-6.3.1.tar.xz",
+    "hash": "sha256-xp/mipWGPq7kFA+Mx+Qsgyy8j2ENfGhyuGXIkFKQFOg="
   },
   "ksshaskpass": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/plasma/6.3.0/ksshaskpass-6.3.0.tar.xz",
-    "hash": "sha256-EXk3lsXE9ut7BgG8AD2Ezo5CFHvwUhLCpr0g38dKNiI="
+    "version": "6.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.1/ksshaskpass-6.3.1.tar.xz",
+    "hash": "sha256-7MFsTcIxmK4CmPbT9B/NG90kwezOHoIqsKu6sPz8qx8="
   },
   "ksystemstats": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/plasma/6.3.0/ksystemstats-6.3.0.tar.xz",
-    "hash": "sha256-ZAr5jGsHagdDan1rka4wGOHlrImea4Q/BNSABZSydzo="
+    "version": "6.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.1/ksystemstats-6.3.1.tar.xz",
+    "hash": "sha256-sISrYbK3O1HSJQvc/r5svL8/0PaltxQa0hGhQaZqTts="
   },
   "kwallet-pam": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/plasma/6.3.0/kwallet-pam-6.3.0.tar.xz",
-    "hash": "sha256-Gie/yXAB5MDFEg7sGjbTcwuqbvnfRPv2jyOjTNVRxn8="
+    "version": "6.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.1/kwallet-pam-6.3.1.tar.xz",
+    "hash": "sha256-fo1V6tlAM9YRgZ1oyLnQFTX2i0a1hVytsYAU5PerRfw="
   },
   "kwayland": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/plasma/6.3.0/kwayland-6.3.0.tar.xz",
-    "hash": "sha256-L21ouJ2rIQN7puzJGmNT0fWjFPe4Bou25gW/XhtrJaw="
+    "version": "6.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.1/kwayland-6.3.1.tar.xz",
+    "hash": "sha256-Ouk8BGplQl1xAgUWyjKtpdl7k+ekICODjHr9sx3SGmI="
   },
   "kwayland-integration": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/plasma/6.3.0/kwayland-integration-6.3.0.tar.xz",
-    "hash": "sha256-S8VCEZQ4TZvDfFRqKg85ZT6VdPK6FqnONqvoyctUOv0="
+    "version": "6.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.1/kwayland-integration-6.3.1.tar.xz",
+    "hash": "sha256-oL+Xas3ZXJ6tYYBcVa/4lNYDB+0jdT4RJD4PzqyATeM="
   },
   "kwin": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/plasma/6.3.0/kwin-6.3.0.tar.xz",
-    "hash": "sha256-Gtl4/FKyG/3SGIQ1VKAVskaJ4MBJBNHLAOLkr8pPSvQ="
+    "version": "6.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.1/kwin-6.3.1.tar.xz",
+    "hash": "sha256-mlC6DqpiCXg73vu2aOV9DL36cc6Ov70X/kRtttdz8kI="
   },
   "kwrited": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/plasma/6.3.0/kwrited-6.3.0.tar.xz",
-    "hash": "sha256-/H0YFVieKNBsbalnsYMSzlB+rMJ+9YG9rtwYNzm2Llw="
+    "version": "6.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.1/kwrited-6.3.1.tar.xz",
+    "hash": "sha256-DxQuRQ4Qh0E3Ur4Z1OPdhnCAxegVbaKBIqdkD+zD2SU="
   },
   "layer-shell-qt": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/plasma/6.3.0/layer-shell-qt-6.3.0.tar.xz",
-    "hash": "sha256-oJiKEqI2ZM/jV7AHDT2Mrs6jsIiC7lIIalpONLiF1EM="
+    "version": "6.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.1/layer-shell-qt-6.3.1.tar.xz",
+    "hash": "sha256-jhnqJly7pLAQ4tSZcUDgyaC7taEbUKzMi9Qzjnr36X8="
   },
   "libkscreen": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/plasma/6.3.0/libkscreen-6.3.0.tar.xz",
-    "hash": "sha256-nveR7vL1xulUKKnaP7c15NIjAIHFRyliyVyDU8AaZDo="
+    "version": "6.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.1/libkscreen-6.3.1.tar.xz",
+    "hash": "sha256-hjJ+7bQsSmMuN2EWwo4QioH8oOxmWGiLoiqq5hZMiKI="
   },
   "libksysguard": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/plasma/6.3.0/libksysguard-6.3.0.tar.xz",
-    "hash": "sha256-vBu7OFslwGQj9vLQRLAMEGy9tVHFz4NIvVkixj1MvLk="
+    "version": "6.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.1/libksysguard-6.3.1.tar.xz",
+    "hash": "sha256-wiPlKQVitSqRDHAmCzyiczRyjmpjWRHrZyaocucXi6Y="
   },
   "libplasma": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/plasma/6.3.0/libplasma-6.3.0.tar.xz",
-    "hash": "sha256-nCzelhWpQ5faaOQpMYJ2jh+9wvQZzbjwDosTo2bVl40="
+    "version": "6.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.1/libplasma-6.3.1.tar.xz",
+    "hash": "sha256-ZFW0r/XYPxWGtLupf/qumziBtrAhguwVNfhy9/CPRgw="
   },
   "milou": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/plasma/6.3.0/milou-6.3.0.tar.xz",
-    "hash": "sha256-gbSDavVLQsHY3zJ1KgcIWtkYYjft2KQ0RV6qk9m9xpE="
+    "version": "6.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.1/milou-6.3.1.tar.xz",
+    "hash": "sha256-pNC/qsu9K9UT4vew2Mu9eqFQnX/yKLjA4dGy5cHgKI0="
   },
   "ocean-sound-theme": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/plasma/6.3.0/ocean-sound-theme-6.3.0.tar.xz",
-    "hash": "sha256-g9nF9oc8uQ4tcepUVUh8QnN+BTUTOM7xnj+MrT68JNo="
+    "version": "6.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.1/ocean-sound-theme-6.3.1.tar.xz",
+    "hash": "sha256-FwsjcbxKmhJj93hxSizL9Hr3xjtN6XWymwewNt387cE="
   },
   "oxygen": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/plasma/6.3.0/oxygen-6.3.0.tar.xz",
-    "hash": "sha256-SpCO5h552/wlIFJ8ZJPvuSeWVXUMxxXx4z2FKk8JaDQ="
+    "version": "6.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.1/oxygen-6.3.1.tar.xz",
+    "hash": "sha256-lpa4pMtcz5N3yxpq0/4dgZG3ZPXPX9Ryb85dPQAAfr4="
   },
   "oxygen-sounds": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/plasma/6.3.0/oxygen-sounds-6.3.0.tar.xz",
-    "hash": "sha256-vqL+XEFKN65mnzmSLMutwUB3kkcEUpfsLQEfoX7MDys="
+    "version": "6.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.1/oxygen-sounds-6.3.1.tar.xz",
+    "hash": "sha256-/vEbkcstwzACPIzqVNUg/AF7srpGzfNvUZKIfoku8L8="
   },
   "plasma-activities": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/plasma/6.3.0/plasma-activities-6.3.0.tar.xz",
-    "hash": "sha256-zLHKLcHeseI13UlvQjVfAFT1gGHs+adZ2fqgopmlbHs="
+    "version": "6.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.1/plasma-activities-6.3.1.tar.xz",
+    "hash": "sha256-bh5PI/nos/je6pME3xF56jCwq2oRy59NfKIbFeV5Gm4="
   },
   "plasma-activities-stats": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/plasma/6.3.0/plasma-activities-stats-6.3.0.tar.xz",
-    "hash": "sha256-tKO4AhZgGP5NTTXNDXxBG1LRy3T/0iochOSUrTA1aC4="
+    "version": "6.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.1/plasma-activities-stats-6.3.1.tar.xz",
+    "hash": "sha256-yAGQHGIUTzDs1+T3sXvI4FpFqxyz2AjI0KHVafAStaY="
   },
   "plasma-browser-integration": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/plasma/6.3.0/plasma-browser-integration-6.3.0.tar.xz",
-    "hash": "sha256-nF7TyOy+Co7PFpdBbL+fNBaUHp339avhebZnvYB4+20="
+    "version": "6.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.1/plasma-browser-integration-6.3.1.tar.xz",
+    "hash": "sha256-kaSXmq4aChMZSLCz+JcIvREGsH59sPwdU708omjaYSc="
   },
   "plasma-desktop": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/plasma/6.3.0/plasma-desktop-6.3.0.tar.xz",
-    "hash": "sha256-u9v6h0tsBOO7M2g+oNCeMmFt6CfflqG2ZKILL1nWnQ4="
+    "version": "6.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.1/plasma-desktop-6.3.1.tar.xz",
+    "hash": "sha256-EZydNhJ0NnBIMghky6/8YSUwy6TqYtbf1QTz7+WyVKQ="
   },
   "plasma-dialer": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/plasma/6.3.0/plasma-dialer-6.3.0.tar.xz",
-    "hash": "sha256-yVB0e4yD15DsY+5YXu0tMw10C3ZcYUFSPQlGNicgV6o="
+    "version": "6.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.1/plasma-dialer-6.3.1.tar.xz",
+    "hash": "sha256-tAHrvzbg2H7Ahaks9jhi3Qtc+Q1arJf+MOuaoRglaY0="
   },
   "plasma-disks": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/plasma/6.3.0/plasma-disks-6.3.0.tar.xz",
-    "hash": "sha256-p2meDmgZMRlSw1FZE5xqESYS3fOVHrdC60zf+2rYbT0="
+    "version": "6.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.1/plasma-disks-6.3.1.tar.xz",
+    "hash": "sha256-6ugUwDPoNzPwklsMvYpADX8wolJOl7IDJmlZazXmbL4="
   },
   "plasma-firewall": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/plasma/6.3.0/plasma-firewall-6.3.0.tar.xz",
-    "hash": "sha256-ll172oqLjZCW6UeLCcRqfR3Mh9z//tHCe3h3kdvjx/A="
+    "version": "6.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.1/plasma-firewall-6.3.1.tar.xz",
+    "hash": "sha256-rSJxJsaGCJ+TadzMlCfAoLzED6bIbI38rmedhMY/Iz0="
   },
   "plasma-integration": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/plasma/6.3.0/plasma-integration-6.3.0.tar.xz",
-    "hash": "sha256-4IL0XHGAfkpBpf7g7uPyc0couMje0EHi+US3UwaGlDM="
+    "version": "6.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.1/plasma-integration-6.3.1.tar.xz",
+    "hash": "sha256-RGVnVx3ItDRHt7ev17gtm6KmBCE5PIXLsQm7ZfVAqcI="
   },
   "plasma-mobile": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/plasma/6.3.0/plasma-mobile-6.3.0.tar.xz",
-    "hash": "sha256-tDkNwsSouZcT1FxR8kG3H/7RGLmKuJqsQND4sL07s5E="
+    "version": "6.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.1/plasma-mobile-6.3.1.tar.xz",
+    "hash": "sha256-6pV4E9pESUQEIBNxnyjGYDAjcQaJd5Ohkq07SaC5aN8="
   },
   "plasma-nano": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/plasma/6.3.0/plasma-nano-6.3.0.tar.xz",
-    "hash": "sha256-q0uhUTOq8nPsHHkfw39FzjBPKH96FwaEn8TtrhtLHQM="
+    "version": "6.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.1/plasma-nano-6.3.1.tar.xz",
+    "hash": "sha256-cnbTzAC4dhIm5Srj9L5MZnHnkckLtTNkMd46d0WZg18="
   },
   "plasma-nm": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/plasma/6.3.0/plasma-nm-6.3.0.tar.xz",
-    "hash": "sha256-IakXwSdy9+KBzi5rewgnN55E97VHomHfRhWdVy0NxeA="
+    "version": "6.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.1/plasma-nm-6.3.1.tar.xz",
+    "hash": "sha256-r8cJO2AMMVzRr3UvitP3mVcxov/FL7ibB04vqIsAAGQ="
   },
   "plasma-pa": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/plasma/6.3.0/plasma-pa-6.3.0.tar.xz",
-    "hash": "sha256-3gT7Kgwe7H+Ek1DVoXyOhP+XLYILXjTTja4LiSJhae0="
+    "version": "6.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.1/plasma-pa-6.3.1.tar.xz",
+    "hash": "sha256-tsXEATNDjxrqSrwoCNwgEl8d8XqUAVbOd65vGV1JtUg="
   },
   "plasma-sdk": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/plasma/6.3.0/plasma-sdk-6.3.0.tar.xz",
-    "hash": "sha256-PXXSJLK3p9ZcextB1NqxIizyXFnqTpwBcK23J9fvQWg="
+    "version": "6.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.1/plasma-sdk-6.3.1.tar.xz",
+    "hash": "sha256-lVEIrjJz6aS87xadFbQCXPP6Dw1Pbgc2flbTlke09wk="
   },
   "plasma-systemmonitor": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/plasma/6.3.0/plasma-systemmonitor-6.3.0.tar.xz",
-    "hash": "sha256-/kZ/X+uSlaAtoQNTCYoC8wBWu5ZAFjV+LOTQwH0wXIg="
+    "version": "6.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.1/plasma-systemmonitor-6.3.1.tar.xz",
+    "hash": "sha256-rgufAUhIlwE8Ds5NXy+wAj2ox/JDnCjtfPA5BJrXG7o="
   },
   "plasma-thunderbolt": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/plasma/6.3.0/plasma-thunderbolt-6.3.0.tar.xz",
-    "hash": "sha256-oMPbVanG0+QMf0t49iH2uF4R9mzPwEkTMzn7jJzh/mw="
+    "version": "6.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.1/plasma-thunderbolt-6.3.1.tar.xz",
+    "hash": "sha256-2SE1dprNJtc2ZGcbJ1rdZXk0aCwJQmNkccU15K+8HxM="
   },
   "plasma-vault": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/plasma/6.3.0/plasma-vault-6.3.0.tar.xz",
-    "hash": "sha256-QU/lNg6xMv8kYyLs6aVkUEES+pWkxGKz8XK5hhPcJdg="
+    "version": "6.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.1/plasma-vault-6.3.1.tar.xz",
+    "hash": "sha256-NmlP79pR3/5L2qU1Ba6JmFGOTHeu1Uc6F+wz7qKvYcQ="
   },
   "plasma-welcome": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/plasma/6.3.0/plasma-welcome-6.3.0.tar.xz",
-    "hash": "sha256-x+iEF4wc0aoKwmBzvZzxJNCjvjkmwCQLeXR3gGchGYQ="
+    "version": "6.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.1/plasma-welcome-6.3.1.tar.xz",
+    "hash": "sha256-QNtYD3aSZXENGY12+Q34faxezQ8c+4RwyZyMPx/WKxs="
   },
   "plasma-workspace": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/plasma/6.3.0/plasma-workspace-6.3.0.tar.xz",
-    "hash": "sha256-FBZ9trlmsVZ7S4uPt77RjZUvK02UR7Uiij9aH7s4xDk="
+    "version": "6.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.1/plasma-workspace-6.3.1.tar.xz",
+    "hash": "sha256-YX0qMjAwStou3Kx9h1nTZt2vmbWb2IU7zkcc9EuTQcU="
   },
   "plasma-workspace-wallpapers": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/plasma/6.3.0/plasma-workspace-wallpapers-6.3.0.tar.xz",
-    "hash": "sha256-1OhrrEgzpN8jmNCBXV+SwH6+W6+X2lIGP0b/XFEPEAo="
+    "version": "6.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.1/plasma-workspace-wallpapers-6.3.1.tar.xz",
+    "hash": "sha256-9ElLw7vxa2dlfx/Pa/YmAr6m6ZSaTgQHRNVX5+F3xg8="
   },
   "plasma5support": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/plasma/6.3.0/plasma5support-6.3.0.tar.xz",
-    "hash": "sha256-uVIBaVez+AM9gfxY+QvxPwL5fuzWbKTmtrCAUHTKYoM="
+    "version": "6.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.1/plasma5support-6.3.1.tar.xz",
+    "hash": "sha256-ZmOW904n3B+0Gqgvyv1aszyHjx6waueTxFviK3CmuWE="
   },
   "plymouth-kcm": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/plasma/6.3.0/plymouth-kcm-6.3.0.tar.xz",
-    "hash": "sha256-pGqGc06TgiXSh8HPpJnVv3jWzFsAjAxD45rdmvd3JS4="
+    "version": "6.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.1/plymouth-kcm-6.3.1.tar.xz",
+    "hash": "sha256-FOGUUdBQ4LwAh7WB3T9n7rghmahyKjPfpjP4/BFW2RE="
   },
   "polkit-kde-agent-1": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/plasma/6.3.0/polkit-kde-agent-1-6.3.0.tar.xz",
-    "hash": "sha256-4H+0PlDvqaRZn/Eo7FExy75nBJ8b/yRnPOkfVbXkQes="
+    "version": "6.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.1/polkit-kde-agent-1-6.3.1.tar.xz",
+    "hash": "sha256-+KzSVw3ok3YF1XFxAXiWV1uG8tXVbmCI7ec/EG2fC7I="
   },
   "powerdevil": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/plasma/6.3.0/powerdevil-6.3.0.tar.xz",
-    "hash": "sha256-y0y+bKuw6j0JipkQNcEc/BhNnJvQZfu6nvNPbAgsE6g="
+    "version": "6.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.1/powerdevil-6.3.1.tar.xz",
+    "hash": "sha256-vG3tC8vCF+g9Eb6CcmqKc35+XzBB19F9PkCz7/ueY5E="
   },
   "print-manager": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/plasma/6.3.0/print-manager-6.3.0.tar.xz",
-    "hash": "sha256-wsR6LEvcOKMuzZaFbVvZzRa/UBFleeV1tbw6T3HHmAw="
+    "version": "6.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.1/print-manager-6.3.1.tar.xz",
+    "hash": "sha256-Wr1OGleC5MMQnFqTLM0YOI7GuSqGYVcRfhwY0vzjCYA="
   },
   "qqc2-breeze-style": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/plasma/6.3.0/qqc2-breeze-style-6.3.0.tar.xz",
-    "hash": "sha256-6x7qYWDPcFIoeYt+zv/DVP1+k/saimSobl059T64on8="
+    "version": "6.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.1/qqc2-breeze-style-6.3.1.tar.xz",
+    "hash": "sha256-KekUqfsUBVIEa/gUEpqGFcGM+08V2n+74bGeb4i9wlo="
   },
   "sddm-kcm": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/plasma/6.3.0/sddm-kcm-6.3.0.tar.xz",
-    "hash": "sha256-o44ChGGmqwQkF9GfLyTFufTEKDias3E4Rjb3C8q3dkw="
+    "version": "6.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.1/sddm-kcm-6.3.1.tar.xz",
+    "hash": "sha256-jpz5ajBr/a5PHPV16X45Mw6k88526wkhZq3R/spcRgw="
   },
   "spacebar": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/plasma/6.3.0/spacebar-6.3.0.tar.xz",
-    "hash": "sha256-Q56khGQDJ4FyYYFITcXkHcAOhfQX7Sbf81XY/U+lW0k="
+    "version": "6.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.1/spacebar-6.3.1.tar.xz",
+    "hash": "sha256-vy5JcIKk5bYpa4NZKYkNI9qbobPbSU+GEjfWlvbEmb8="
   },
   "spectacle": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/plasma/6.3.0/spectacle-6.3.0.tar.xz",
-    "hash": "sha256-voCrvB6AvESTcRCJWAqQWEhJlgiiSXvj1+uBy7+HYJk="
+    "version": "6.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.1/spectacle-6.3.1.tar.xz",
+    "hash": "sha256-DzZLBd/MDGPB62luWTGPg6nIPUFi9WVrT6X+KdrMgU4="
   },
   "systemsettings": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/plasma/6.3.0/systemsettings-6.3.0.tar.xz",
-    "hash": "sha256-dxubbLveFf6GDKZewJo4xuF1yRSCnlVt5WwTYmkaxoA="
+    "version": "6.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.1/systemsettings-6.3.1.tar.xz",
+    "hash": "sha256-DQMlonuIM5JbSGx8DtfKVvcflNH8ou6K/YyH7BJva28="
   },
   "wacomtablet": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/plasma/6.3.0/wacomtablet-6.3.0.tar.xz",
-    "hash": "sha256-wFdo6kWRe1WZojxYze8xzRIcQhOvD/xwDK8qGcvBWDU="
+    "version": "6.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.1/wacomtablet-6.3.1.tar.xz",
+    "hash": "sha256-1jYb+u2eItJy9Di+5TY5GUvF+Z5Mb5E4Et9mTXGTdX8="
   },
   "xdg-desktop-portal-kde": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/plasma/6.3.0/xdg-desktop-portal-kde-6.3.0.tar.xz",
-    "hash": "sha256-swz1cWaFvqkWG3rD3LqqMRVmJzmYUNdFksBunNTdD1E="
+    "version": "6.3.1",
+    "url": "mirror://kde/stable/plasma/6.3.1/xdg-desktop-portal-kde-6.3.1.tar.xz",
+    "hash": "sha256-/ynkBVLbb6tvJxf5dCtgWYPGqeDtvzYEId4ZADpelWc="
   }
 }
\ No newline at end of file
diff --git a/pkgs/kde/plasma/kwin/default.nix b/pkgs/kde/plasma/kwin/default.nix
index 97906adebdfb..e213e27843f5 100644
--- a/pkgs/kde/plasma/kwin/default.nix
+++ b/pkgs/kde/plasma/kwin/default.nix
@@ -30,13 +30,6 @@ mkKdeDerivation {
     ./0003-plugins-qpa-allow-using-nixos-wrapper.patch
     ./0001-NixOS-Unwrap-executable-name-for-.desktop-search.patch
     ./0001-Lower-CAP_SYS_NICE-from-the-ambient-set.patch
-
-    # Backport recommended crash fix
-    # FIXME: remove in 6.3.1
-    (fetchpatch {
-      url = "https://invent.kde.org/plasma/kwin/-/commit/c97bc26ca9de8b1462f6ccb05fb2dafe01cd82cb.patch";
-      hash = "sha256-g8CsSKt3flTXAm80NbFuq+sT8l93mfyUBl2aBpP5zqY=";
-    })
   ];
 
   postPatch = ''
diff --git a/pkgs/kde/plasma/plasma-desktop/default.nix b/pkgs/kde/plasma/plasma-desktop/default.nix
index 7933541b4501..2a8e8df9d740 100644
--- a/pkgs/kde/plasma/plasma-desktop/default.nix
+++ b/pkgs/kde/plasma/plasma-desktop/default.nix
@@ -43,6 +43,11 @@ mkKdeDerivation {
     (replaceVars ./wallpaper-paths.patch {
       wallpapers = "${lib.getBin breeze}/share/wallpapers";
     })
+
+    # Fix build failure due to C++ template nonsense
+    # Submitted upstream: https://invent.kde.org/plasma/plasma-desktop/-/merge_requests/2833
+    # FIXME: remove when merged
+    ./fix-build.patch
   ];
 
   extraNativeBuildInputs = [ pkg-config ];
diff --git a/pkgs/kde/plasma/plasma-desktop/fix-build.patch b/pkgs/kde/plasma/plasma-desktop/fix-build.patch
new file mode 100644
index 000000000000..9729ffb46bb5
--- /dev/null
+++ b/pkgs/kde/plasma/plasma-desktop/fix-build.patch
@@ -0,0 +1,107 @@
+diff --git a/kcms/libkwindevices/inputdevice.cpp b/kcms/libkwindevices/inputdevice.cpp
+index 9a437137077390a61152be96ac69b4f5e992d062..aea0952143a29a4b2bf06777f737a84cbd6e5b6d 100644
+--- a/kcms/libkwindevices/inputdevice.cpp
++++ b/kcms/libkwindevices/inputdevice.cpp
+@@ -10,44 +10,6 @@
+ 
+ #include "logging.h"
+ 
+-template<typename T>
+-bool InputDevice::Prop<T>::save()
+-{
+-    if (!isSupported() || !m_value || m_prop.isConstant()) {
+-        qCDebug(LIBKWINDEVICES) << "skipping" << this << m_value.has_value() << isSupported() << m_prop.name();
+-        return false;
+-    }
+-
+-    auto iface = m_device->m_iface.get();
+-    const bool ret = m_prop.write(iface, *m_value);
+-    if (ret) {
+-        m_configValue = *m_value;
+-    }
+-    return ret;
+-}
+-
+-template<typename T>
+-void InputDevice::Prop<T>::set(T newVal)
+-{
+-    if (!m_value) {
+-        value();
+-    }
+-
+-    Q_ASSERT(isSupported());
+-    if (m_value != newVal) {
+-        m_value = newVal;
+-        if (m_changedSignalFunction) {
+-            (m_device->*m_changedSignalFunction)();
+-        }
+-    }
+-}
+-
+-template<typename T>
+-bool InputDevice::Prop<T>::changed() const
+-{
+-    return m_value.has_value() && m_value.value() != m_configValue;
+-}
+-
+ InputDevice::InputDevice(const QString &dbusName, QObject *parent)
+     : QObject(parent)
+ {
+diff --git a/kcms/libkwindevices/inputdevice.h b/kcms/libkwindevices/inputdevice.h
+index 93f9753cfae3c8795c5493566f7e51c806710983..f5589b095f39aa76071f67b8ee544a71585a479a 100644
+--- a/kcms/libkwindevices/inputdevice.h
++++ b/kcms/libkwindevices/inputdevice.h
+@@ -269,12 +269,29 @@ private:
+             }
+         }
+ 
+-        void set(T newVal);
++        void set(T newVal) {
++            if (!m_value) {
++                value();
++            }
++        
++            Q_ASSERT(isSupported());
++            if (m_value != newVal) {
++                m_value = newVal;
++                if (m_changedSignalFunction) {
++                    (m_device->*m_changedSignalFunction)();
++                }
++            }
++        }
++
+         T defaultValue() const
+         {
+             return m_defaultValueFunction ? (m_device->m_iface.get()->*m_defaultValueFunction)() : T();
+         }
+-        bool changed() const;
++        
++        bool changed() const {
++            return m_value.has_value() && m_value.value() != m_configValue;
++        }
++
+         void set(const Prop<T> &p)
+         {
+             set(p.value());
+@@ -286,7 +303,20 @@ private:
+             return !m_supportedFunction || (iface->*m_supportedFunction)();
+         }
+ 
+-        bool save();
++        bool save() {
++            if (!isSupported() || !m_value || m_prop.isConstant()) {
++                qDebug() << "skipping" << this << m_value.has_value() << isSupported() << m_prop.name();
++                return false;
++            }
++        
++            auto iface = m_device->m_iface.get();
++            const bool ret = m_prop.write(iface, *m_value);
++            if (ret) {
++                m_configValue = *m_value;
++            }
++            return ret;
++        }
++
+         bool isDefaults() const
+         {
+             return m_value == defaultValue();
