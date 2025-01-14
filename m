From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nautilus: fix cross compilation
Date: Tue, 14 Jan 2025 12:48:14 +0000
Message-ID: <373662.c2589828464@nixpkgs.nixlore.dev>
In-Reply-To: <373662@nixpkgs.nixlore.dev>
References: <373662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373662#issuecomment-2589828464
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure the fix works as intended
```
> rg localsearch /nix/store/15da83wrcqwyl68hwv6jdgh4wvlj8g30-nautilus-aarch64-unknown-linux-gnu-47.1/
/nix/store/15da83wrcqwyl68hwv6jdgh4wvlj8g30-nautilus-aarch64-unknown-linux-gnu-47.1/share/dbus-1/services/org.gnome.Nautilus.Tracker3.Miner.Files.service
3:Exec=/app/libexec/localsearch-3 --domain-ontology /nix/store/15da83wrcqwyl68hwv6jdgh4wvlj8g30-nautilus-aarch64-unknown-linux-gnu-47.1/share/localsearch3/domain-ontologies/org.gnome.Nautilus.domain.rule --initial-sleep 0
5:# Miner details needed for localsearch-control

/nix/store/15da83wrcqwyl68hwv6jdgh4wvlj8g30-nautilus-aarch64-unknown-linux-gnu-47.1/share/dbus-1/services/org.gnome.Nautilus.Tracker3.Miner.Extract.service
3:Exec=/app/libexec/localsearch-extractor-3 --domain-ontology /nix/store/15da83wrcqwyl68hwv6jdgh4wvlj8g30-nautilus-aarch64-unknown-linux-gnu-47.1/share/localsearch3/domain-ontologies/org.gnome.Nautilus.domain.rule
5:# Miner details needed for localsearch-control
```
I would think those Exec= lines should point to the binary. Maybe a gnome maintainer can check whether it is okay as is or not.
