From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/geoclue2: add compass and static sources
Date: Mon, 26 Aug 2024 09:32:13 +0000
Message-ID: <329654.c2309773253@nixpkgs.nixlore.dev>
In-Reply-To: <329654@nixpkgs.nixlore.dev>
References: <329654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329654#issuecomment-2309773253
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rvl I've faithfully copied your implementation into the geoclue module, with only two minor changes:
1. The default mode for `/etc/geolocation` is set to `0600`. As discussed above this is useless, but nonnegative.
2. I've removed `geoclue/conf.d/static.conf`, preferring to add its contents to `geoclue/geoclue.conf` for consistency.

For consistency options like `enableWifi` and `enableNmea` should be renamed to `wifi.enable` and `network-nmea.enable`. In addition, `submitData`, `submissionUrl`, `submissionNick`, and `geoProviderUrl` should be renamed `wifi.submit-data`, `wifi.submission-url`, `wifi.submission-nick`, and `wifi.url`, respectively. Should this be done in this PR or a follow-up? 

I am ambivalent about doing the renaming at all because it creates churn without much benefit but I do think the current option names do not follow the conventions that most NixOS modules follow.
