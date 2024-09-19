From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/wpa_supplicant: explicitly set channel
Date: Thu, 19 Sep 2024 17:48:13 +0000
Message-ID: <343079.patch.d2e6b8dac628@nixpkgs.nixlore.dev>
In-Reply-To: <343079@nixpkgs.nixlore.dev>
References: <343079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343079/commits/d2e6b8dac628c1a757c5b341ca2d9c4d2d49163d
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mac80211_hwsim can't emulate ACS, so explicitly choose a channel.
---
 nixos/tests/wpa_supplicant.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/wpa_supplicant.nix b/nixos/tests/wpa_supplicant.nix
index 808e39b03644..7ca70864b837 100644
--- a/nixos/tests/wpa_supplicant.nix
+++ b/nixos/tests/wpa_supplicant.nix
@@ -21,6 +21,7 @@ let
         enable = true;
         radios.wlan0 = {
           band = "2g";
+          channel = 6;
           countryCode = "US";
           networks = {
             wlan0 = {
