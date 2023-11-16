From: "gauravjuvekar" <gauravjuvekar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hostapd: remove managementFrameProtection in favour of clearer default
Date: Thu, 16 Nov 2023 19:36:01 +0000
Message-ID: <263138.c1815190165@nixpkgs.nixlore.dev>
In-Reply-To: <263138@nixpkgs.nixlore.dev>
References: <263138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263138#issuecomment-1815190165
X-GitHub-Login: gauravjuvekar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to have broken wpa2 on a raspberry pi 4.

This config is supposed to work as wpa2-psk (personal)
```
  age.secrets."hostapd_wpa_password".file = ./secrets/hostapd_wpa_password.age;
  services.hostapd.enable = true;
  services.hostapd.radios."wlan0" =
    {
      band = "2g";
      countryCode = "US";
      channel = 7;
      networks."wlan0" =
        {
          ssid = "gaurav-iot";
          authentication =
            {
              mode = "wpa2-sha256";
              wpaPasswordFile = config.age.secrets."hostapd_wpa_password".path;
            };
        };
      wifi4.capabilities = [ "SHORT-GI-20" ];
    };
```
It is detected as an enterprise network in Android with commit 9e7c877de75835018551bbd3029ac4d83f3e31cc

![image](https://github.com/NixOS/nixpkgs/assets/2271906/8928e3b1-c8ba-442c-b71d-34834a08b6fc)
```
# Radio base configuration: wlan0
################################

channel=7
country_code=US
driver=nl80211
ht_capab=[SHORT-GI-20]
hw_mode=g
ieee80211ac=1
ieee80211d=1
ieee80211h=1
ieee80211n=1
noscan=0
require_ht=0
require_vht=0
vht_capab=
vht_oper_chwidth=0


# BSS 0: wlan0
################################

interface=wlan0
ap_isolate=0
auth_algs=1
ctrl_interface=/run/hostapd
ctrl_interface_group=wheel
ieee80211w=1                   # << Changes from 2 to 1
ignore_broadcast_ssid=0
logger_stdout=-1
logger_stdout_level=2
logger_syslog=-1
logger_syslog_level=2
macaddr_acl=0
rsn_pairwise=CCMP
sae_require_mfp=1              # << Added
ssid=gaurav-iot
utf8_ssid=gaurav-iot
wmm_enabled=1
wpa=2
wpa_key_mgmt=WPA-PSK-SHA256
wpa_pairwise=CCMP
wpa_passphrase= < ... >
```
With commit 9f7335d44912c5af97e7dc01caba7c6340442f82
![image](https://github.com/NixOS/nixpkgs/assets/2271906/659e87a1-70e6-42dc-b93f-43787a2f4bd1)
```
# Radio base configuration: wlan0
################################

channel=7
country_code=US
driver=nl80211
ht_capab=[SHORT-GI-20]
hw_mode=g
ieee80211ac=1
ieee80211d=1
ieee80211h=1
ieee80211n=1
noscan=0
require_ht=0
require_vht=0
vht_capab=
vht_oper_chwidth=0


# BSS 0: wlan0
################################

interface=wlan0
ap_isolate=0
auth_algs=1
ctrl_interface=/run/hostapd
ctrl_interface_group=wheel
ieee80211w=2
ignore_broadcast_ssid=0
logger_stdout=-1
logger_stdout_level=2
logger_syslog=-1
logger_syslog_level=2
macaddr_acl=0
rsn_pairwise=CCMP
ssid=gaurav-iot
utf8_ssid=gaurav-iot
wmm_enabled=1
wpa=2
wpa_key_mgmt=WPA-PSK-SHA256
wpa_pairwise=CCMP
wpa_passphrase= < ... >
```
