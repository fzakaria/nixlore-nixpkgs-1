From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-wifi-hotspot: fails to run hostapd
Date: Sat, 25 Jan 2025 08:19:48 +0000
Message-ID: <376608.c2613838410@nixpkgs.nixlore.dev>
In-Reply-To: <376608@nixpkgs.nixlore.dev>
References: <376608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376608#issuecomment-2613838410
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works for me.

![Image](https://github.com/user-attachments/assets/9b044319-017b-4ba0-8126-24a374e49639)
```log
❯  wihotspot 
Couldn't open config file for reading.
pkexec --user root create_ap wlp13s0 enp14s0 'John' 'testhellobro' --mkconfig /etc/create_ap.conf 
Config options written to '/etc/create_ap.conf'
```
Indeed the file `/etc/create_ap.conf` didn't exist before but it was created after I setup a connection.
```log
❯  sudo cat /etc/create_ap.conf                                               
[sudo] password for masum: 
CHANNEL=default
GATEWAY=192.168.12.1
WPA_VERSION=2
ETC_HOSTS=0
DHCP_DNS=gateway
NO_DNS=0
NO_DNSMASQ=0
HIDDEN=0
MAC_FILTER=0
MAC_FILTER_ACCEPT=/etc/hostapd/hostapd.accept
ISOLATE_CLIENTS=0
SHARE_METHOD=nat
IEEE80211N=0
IEEE80211AC=0
IEEE80211AX=0
HT_CAPAB=[HT40+]
VHT_CAPAB=
DRIVER=nl80211
NO_VIRT=0
COUNTRY=
FREQ_BAND=2.4
NEW_MACADDR=
DAEMONIZE=0
DAEMON_PIDFILE=
DAEMON_LOGFILE=/dev/null
DNS_LOGFILE=
NO_HAVEGED=0
WIFI_IFACE=wlp13s0
INTERNET_IFACE=enp14s0
SSID=John
PASSPHRASE=testhellobro
USE_PSK=0
ADDN_HOSTS=
```
