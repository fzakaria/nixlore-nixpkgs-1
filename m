From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-verge-rev: 1.7.5 -> 1.7.7; clash-verge-rev: build from source; clash-verge-rev: add bot-wxt1221 as maintainers;
Date: Sun, 25 Aug 2024 07:09:51 +0000
Message-ID: <335998.c2308707345@nixpkgs.nixlore.dev>
In-Reply-To: <335998@nixpkgs.nixlore.dev>
References: <335998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335998#issuecomment-2308707345
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can use linkFarm:

```nix
linkFarm pname {
  "bin/clash-verge-service" = "${service}/bin/clash-verge-service";
  "bin/clash-verge" = "${unwrapped}/bin/clash-verge";
  "bin/verge-mihomo" = "${mihomo}/bin/mihomo";
  "lib/clash-verge/resources/geoip.dat" = "${v2ray-geoip}/share/v2ray/geoip.dat";
  "lib/clash-verge/resources/geosite.dat" = "${v2ray-domain-list-community}/share/v2ray/geosite.dat";
  "lib/clash-verge/resources/Country.mmdb" = dbip-country-lite.mmdb;
  share = "${unwrapped}/share";
}
```
