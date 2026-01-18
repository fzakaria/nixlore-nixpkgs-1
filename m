From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_dbus:_1.14.10_=E2=86=92_1.16.2?=
Date: Sun, 18 Jan 2026 23:34:15 +0000
Message-ID: <386170.c3765878196@nixpkgs.nixlore.dev>
In-Reply-To: <386170@nixpkgs.nixlore.dev>
References: <386170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386170#issuecomment-3765878196
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I picked some random nixosTests that had dbus in their test definitions, but needed to apply this patch to get libjack2 to build:

```diff
𑁱 git --no-pager diff
diff --git i/pkgs/by-name/ja/jack2/package.nix w/pkgs/by-name/ja/jack2/package.nix
index 5ff5b4b47661..5f460514b1d7 100644
--- i/pkgs/by-name/ja/jack2/package.nix
+++ w/pkgs/by-name/ja/jack2/package.nix
@@ -16,6 +16,7 @@

   # Optional Dependencies
   dbus ? null,
+  expat, # for dbus
   libffado ? null,
   alsa-lib ? null,

@@ -66,6 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
     optLibffado
     optAlsaLib
   ]
+  ++ lib.optionals (optDbus != null) [ expat ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     aften
   ]
```

After adding that patch I was able to build these on x86_64-linux.

```
nix build -f . nixosTests.switchTest nixosTests.restic nixosTests.dconf nixosTests.wpa_supplicant --print-out-paths
Finished at 18:33:16 after 1m13s
/nix/store/8qamp42wqqzcr1p6x0fggjgkfzhrcxdn-vm-test-run-switch-test
/nix/store/bqasg5gygfaamxvd5v61r6k0w9bnddmp-vm-test-run-restic
/nix/store/06y75n34bmv8ww9bvvsm1pyfxv9dmwqp-vm-test-run-dconf
/nix/store/ry74zfm4y19kgcldzdpcy4h52y6qqzis-vm-test-run-wpa_supplicant-basic
/nix/store/ip13yjif88sm9bxdk57a3mrq90nd5yl1-vm-test-run-wpa_supplicant-mixed-using-sae
/nix/store/j9raiip1b9gsvqnaarxngaczj1advcwd-vm-test-run-wpa_supplicant-mixed-using-wpa2
/nix/store/zsfvfqwzlxm0gcss5kc02myglyrgmwy1-vm-test-run-wpa_supplicant-imperative
/nix/store/qd6r0mqb2n0wlcyl1rymar2dfq7727l0-vm-test-run-wpa_supplicant-sae-only
/nix/store/m1hsd78h7wsz1247xvzm7i18j7q39pyj-vm-test-run-wpa_supplicant-bssid-guard
/nix/store/6rghbiq8qw2r3iygx8p40zlri260vwi9-vm-test-run-wpa_supplicant-legacy
```
