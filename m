From: "ScharadaValcta" <ScharadaValcta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AdGuardHome: rewrites doesnt get written in the AdGuardHome.yaml
Date: Wed, 05 Feb 2025 19:14:37 +0000
Message-ID: <379646.c2637815922@nixpkgs.nixlore.dev>
In-Reply-To: <379646@nixpkgs.nixlore.dev>
References: <379646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379646#issuecomment-2637815922
X-GitHub-Login: ScharadaValcta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added mutableSettings = false
now none of the rewrite are there
```
  services.adguardhome = {
    enable = true;
    port = 80;
    mutableSettings = false;
    settings = {
      dataDir = "/var/lib/adguardhome";
      logDir = "/var/log/adguardhome";
      listenHost = "0.0.0.0";
      #http.address = "127.0.0.1:80";
      #bind_port = 80;
      dns = {
        bootstrap_dns = [
          "9.9.9.9" #dns.quad9.net
          "149.112.112.112" #dns.quad9.net
        ];
        upstream_dns = [
          "9.9.9.9" #dns.quad9.net
          "149.112.112.112" #dns.quad9.net
        ];
        rewrites = [
          { domain = "adguard.local"; answer = "10.76.15.11";}
          { domain = "media-server.local"; answer = "10.76.15.210";}
          { domain = "paperless.local"; answer = "10.76.15.210";}
          { domain = "audiobookshelf.local"; answer = "10.76.15.210";}
          { domain = "jellyfin.local"; answer = "10.76.15.210";}
          { domain = "tandoor.local"; answer = "10.76.15.210";}
          { domain = "arm.local"; answer = "10.76.15.210";}
          #{ domain = "nextcloud.local"; answer = "10.76.15.210";}
          #gpodder.net
        ];
      };
      #filtering = {
      #  protection_enabled = true;
      #  filtering_enabled = true;
      #  parental_enabled = false;
      #  safe_search.enabled = false;
      #};
      filters = map(url: { enabled = true; url = url; }) [
        "https://raw.githubusercontent.com/ScharadaValcta/ad-guard-list/refs/heads/main/app-adds.txt" #my own list
        "https://adguardteam.github.io/HostlistsRegistry/assets/filter_1.txt"
        "https://adguardteam.github.io/HostlistsRegistry/assets/filter_2.txt"
        "https://adguardteam.github.io/HostlistsRegistry/assets/filter_3.txt"
        "https://adguardteam.github.io/HostlistsRegistry/assets/filter_4.txt"
        "https://adguardteam.github.io/HostlistsRegistry/assets/filter_5.txt"
        "https://adguardteam.github.io/HostlistsRegistry/assets/filter_6.txt"
        "https://adguardteam.github.io/HostlistsRegistry/assets/filter_7.txt"
        "https://adguardteam.github.io/HostlistsRegistry/assets/filter_8.txt"
        "https://adguardteam.github.io/HostlistsRegistry/assets/filter_9.txt" # The Big List of Hacked Malware Web Sites
        "https://adguardteam.github.io/HostlistsRegistry/assets/filter_11.txt" # malicious url blocklist
        "https://raw.githubusercontent.com/StevenBlack/hosts/master/hosts"
        "https://raw.githubusercontent.com/RPiList/specials/master/Blocklisten/notserious"
        "https://raw.githubusercontent.com/RPiList/specials/master/Blocklisten/Phishing-Angriffe"
        "https://raw.githubusercontent.com/RPiList/specials/master/Blocklisten/spam.mails"
        "https://raw.githubusercontent.com/RPiList/specials/master/Blocklisten/Win10Telemetry"
        "https://raw.githubusercontent.com/RPiList/specials/master/Blocklisten/easylist"
        "https://raw.githubusercontent.com/RPiList/specials/master/Blocklisten/samsung"
        "https://raw.githubusercontent.com/RPiList/specials/master/Blocklisten/crypto"
        "https://raw.githubusercontent.com/RPiList/specials/master/Blocklisten/gambling"
        "https://raw.githubusercontent.com/RPiList/specials/master/Blocklisten/Fake-Science"
        "https://raw.githubusercontent.com/RPiList/specials/master/Blocklisten/Corona-Blocklist"
        "https://raw.githubusercontent.com/RPiList/specials/master/Blocklisten/malware"
        "https://raw.githubusercontent.com/RPiList/specials/master/Blocklisten/MS-Office-Telemetry"
        "https://raw.github.com/notracking/hosts-blocklists/master/hostnames.txt"
        "https://raw.githubusercontent.com/Perflyst/PiHoleBlocklist/master/SmartTV.txt"
        "https://raw.githubusercontent.com/Perflyst/PiHoleBlocklist/master/android-tracking.txt"
        "https://raw.githubusercontent.com/Perflyst/PiHoleBlocklist/master/AmazonFireTV.txt"
        "https://raw.githubusercontent.com/wlqY8gkVb9w1Ck5MVD4lBre9nWJez8/W10TelemetryBlocklist/master/W10TelemetryBlocklist"
        "https://raw.githubusercontent.com/crazy-max/WindowsSpyBlocker/master/data/hosts/spy.txt"
        "https://v.firebog.net/hosts/Easyprivacy.txt"
        "https://s3.amazonaws.com/lists.disconnect.me/simple_tracking.txt"
        "https://gitlab.com/quidsup/notrack-blocklists/raw/master/notrack-blocklist.txt"
        "https://www.github.developerdan.com/hosts/lists/ads-and-tracking-extended.txt"
        "https://hostfiles.frogeye.fr/firstparty-trackers-hosts.txt"
        "https://raw.githubusercontent.com/RPiList/specials/master/Blocklisten/Streaming"
        "https://raw.githubusercontent.com/Monstanner/DuckDuckGo-Fakeshops-Blocklist/main/Blockliste"
        "https://raw.githubusercontent.com/anudeepND/blacklist/master/adservers.txt"
        "https://v.firebog.net/hosts/Easylist.txt"
        "https://v.firebog.net/hosts/Prigent-Ads.txt"
        "https://v.firebog.net/hosts/AdguardDNS.txt"
        "https://adaway.org/hosts.txt"
        "https://s3.amazonaws.com/lists.disconnect.me/simple_ad.txt"
        "https://raw.githubusercontent.com/FadeMind/hosts.extras/master/UncheckyAds/hosts"
        "https://gitlab.com/quidsup/notrack-blocklists/raw/master/notrack-malware.txt"
        "https://v.firebog.net/hosts/Prigent-Malware.txt"
        "https://s3.amazonaws.com/lists.disconnect.me/simple_malvertising.txt"
        "https://raw.githubusercontent.com/Spam404/lists/master/main-blacklist.txt"
        "https://raw.githubusercontent.com/FadeMind/hosts.extras/master/add.Risk/hosts"
        "https://osint.digitalside.it/Threat-Intel/lists/latestdomains.txt"
        "https://raw.githubusercontent.com/PolishFiltersTeam/KADhosts/master/KADomains.txt"
        "https://raw.githubusercontent.com/DandelionSprout/adfilt/master/Alternate%20versions%20Anti-Malware%20List/AntiMalwareHosts.txt"
        "https://raw.githubusercontent.com/FadeMind/hosts.extras/master/add.Spam/hosts"
        "https://urlhaus.abuse.ch/downloads/hostfile/"
        "https://raw.githubusercontent.com/AmnestyTech/investigations/master/2021-07-18_nso/domains.txt"
        "https://raw.githubusercontent.com/namePlayer/dhl-scamlist/main/dns-blocklists/pihole-blacklist"
        "https://zerodot1.gitlab.io/CoinBlockerLists/hosts"
        "https://v.firebog.net/hosts/static/w3kbl.txt"
        "https://raw.githubusercontent.com/SoftCreatR/fakerando-domains/main/all.txt"
        "https://raw.githubusercontent.com/bloodhunterd/pi-hole-blocklists/master/Baidu.txt"
        "https://raw.githubusercontent.com/bloodhunterd/pi-hole-blocklists/master/Synology.txt"
        "https://raw.githubusercontent.com/bloodhunterd/pi-hole-blocklists/master/Xiaomi.txt"
        #"https://raw.githubusercontent.com/jmdugan/blocklists/master/corporations/facebook/all"
      ];
    };
  };
```

![Image](https://github.com/user-attachments/assets/da945787-21b2-46dc-940f-7da4955bacd8)
