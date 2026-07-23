From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mullvad-vpn: build from source, inherit mullvad version
Date: Thu, 23 Jul 2026 09:42:31 +0000
Message-ID: <414831.c5056918081@nixpkgs.nixlore.dev>
In-Reply-To: <414831@nixpkgs.nixlore.dev>
References: <414831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414831#issuecomment-5056918081
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the patch was applied incorrectly. Fix to the current (7985103)  is the following:

```
diff --git a/pkgs/by-name/mu/mullvad-vpn/distribution.cjs.patch b/pkgs/by-name/mu/mullvad-vpn/distribution.cjs.patch
index 6f554fcc67..4c900f7838 100644
--- a/pkgs/by-name/mu/mullvad-vpn/distribution.cjs.patch
+++ b/pkgs/by-name/mu/mullvad-vpn/distribution.cjs.patch
@@ -10,8 +10,7 @@
      extraResources: [
        { from: distAssets('ca.crt'), to: '.' },
        { from: distAssets('relays/relays.json'), to: '.' },
-@@ -170,12 +171,7 @@ function newConfig() {
- 
+@@ -180,11 +181,7 @@
      linux: {
        target: [
          {

```
