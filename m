From: "rck" <rck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: android-udev-rules in 23.11 generates lots of warnings in journal (fix included)
Date: Mon, 11 Dec 2023 11:09:02 +0000
Message-ID: <273520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273520
X-GitHub-Login: rck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```
Dez 11 12:00:02 nixos systemd-udevd[860]: /nix/store/izrbhhbpcjg784hhf6ijirjw2n9zq70v-udev-rules/51-android.rules:206 Invalid key/value pair, ignoring.
Dez 11 12:00:02 nixos systemd-udevd[860]: /nix/store/izrbhhbpcjg784hhf6ijirjw2n9zq70v-udev-rules/51-android.rules:207 Invalid key/value pair, ignoring.
Dez 11 12:00:02 nixos systemd-udevd[860]: /nix/store/izrbhhbpcjg784hhf6ijirjw2n9zq70v-udev-rules/51-android.rules:517 Invalid key/value pair, ignoring.
Dez 11 12:00:02 nixos systemd-udevd[860]: /nix/store/izrbhhbpcjg784hhf6ijirjw2n9zq70v-udev-rules/51-android.rules:518 Invalid key/value pair, ignoring.
Dez 11 12:00:02 nixos systemd-udevd[860]: /nix/store/izrbhhbpcjg784hhf6ijirjw2n9zq70v-udev-rules/51-android.rules:521 Invalid key/value pair, ignoring.
Dez 11 12:00:02 nixos systemd-udevd[860]: /nix/store/izrbhhbpcjg784hhf6ijirjw2n9zq70v-udev-rules/51-android.rules:157 GOTO="go_adb" has no matching label, ignoring.
Dez 11 12:00:02 nixos systemd-udevd[860]: /nix/store/izrbhhbpcjg784hhf6ijirjw2n9zq70v-udev-rules/51-android.rules:157 The line has no effect any more, dropping.
Dez 11 12:00:02 nixos systemd-udevd[860]: /nix/store/izrbhhbpcjg784hhf6ijirjw2n9zq70v-udev-rules/51-android.rules:158 GOTO="go_adbrndis" has no matching label, ignoring.
Dez 11 12:00:02 nixos systemd-udevd[860]: /nix/store/izrbhhbpcjg784hhf6ijirjw2n9zq70v-udev-rules/51-android.rules:158 The line has no effect any more, dropping.
Dez 11 12:00:02 nixos systemd-udevd[860]: /nix/store/izrbhhbpcjg784hhf6ijirjw2n9zq70v-udev-rules/51-android.rules:159 GOTO="go_adbmtp" has no matching label, ignoring.
Dez 11 12:00:02 nixos systemd-udevd[860]: /nix/store/izrbhhbpcjg784hhf6ijirjw2n9zq70v-udev-rules/51-android.rules:159 The line has no effect any more, dropping.
Dez 11 12:00:02 nixos systemd-udevd[860]: /nix/store/izrbhhbpcjg784hhf6ijirjw2n9zq70v-udev-rules/51-android.rules:160 GOTO="go_adbptp" has no matching label, ignoring.
Dez 11 12:00:02 nixos systemd-udevd[860]: /nix/store/izrbhhbpcjg784hhf6ijirjw2n9zq70v-udev-rules/51-android.rules:160 The line has no effect any more, dropping.
Dez 11 12:00:02 nixos systemd-udevd[860]: /nix/store/izrbhhbpcjg784hhf6ijirjw2n9zq70v-udev-rules/51-android.rules:161 GOTO="go_adbmidi" has no matching label, ignoring.
Dez 11 12:00:02 nixos systemd-udevd[860]: /nix/store/izrbhhbpcjg784hhf6ijirjw2n9zq70v-udev-rules/51-android.rules:161 The line has no effect any more, dropping.
Dez 11 12:00:02 nixos systemd-udevd[860]: /nix/store/izrbhhbpcjg784hhf6ijirjw2n9zq70v-udev-rules/51-android.rules:162 GOTO="go_adb" has no matching label, ignoring.
Dez 11 12:00:02 nixos systemd-udevd[860]: /nix/store/izrbhhbpcjg784hhf6ijirjw2n9zq70v-udev-rules/51-android.rules:162 The line has no effect any more, dropping.
```

### Fix

I think this was fixed upstream in https://github.com/M0Rf30/android-udev-rules/commit/965d00dcf34ac7fd1bebb4ef82ac703d354ae116

updating to the latest version fixed the bug for me. I think this should be backported to stable/the new version should be used.

```
diff --git a/pkgs/os-specific/linux/android-udev-rules/default.nix b/pkgs/os-specific/linux/android-udev-rules/default.nix
index 07cdbf6bdce7..3b91980903a5 100644
--- a/pkgs/os-specific/linux/android-udev-rules/default.nix
+++ b/pkgs/os-specific/linux/android-udev-rules/default.nix
@@ -6,13 +6,13 @@

 stdenv.mkDerivation rec {
   pname = "android-udev-rules";
-  version = "20231030";
+  version = "20231207";

   src = fetchFromGitHub {
     owner = "M0Rf30";
     repo = "android-udev-rules";
     rev = version;
-    sha256 = "sha256-+h0FwvfIoluhldOi6cgVDvmNWe1Lvj1SV3pL8Zh+gRM=";
+    sha256 = "sha256-wNGIDOHbQ4qtKqtGqLOGEopWgnox3cATY77daRNVUFM=";
   };

   installPhase = ''
```

### Notify maintainers
@r-ryantm 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.4, NixOS, 23.11 (Tapir), 23.11.git.b4372c4924d9M`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11, nixos-hardware"`
 - channels(roland): `"nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/273520
