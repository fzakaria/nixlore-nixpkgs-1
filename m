From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/wpa_supplicant: cannot use secret SSIDs
Date: Sun, 05 Jan 2025 09:58:40 +0000
Message-ID: <370938.c2571569435@nixpkgs.nixlore.dev>
In-Reply-To: <370938@nixpkgs.nixlore.dev>
References: <370938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370938#issuecomment-2571569435
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since SSIDs are always quoted you cannot use "ext:secret_name" as an SSID since it is interpreted literally in quotes

It has nothing to do with being quoted or not: it's just that the external storage mechanism is only implemented for `psk` and `password` (in wpa_supplicant, not NixOS). 

> Previously we could use secret SSIDs using the "@secret_name@" syntax

Yes, but the substitution was never intended for anything other than passwords.

> I think it would be even more ideal to have a method that would allow for loading an arbitrary number of networks from a config: e.g.

While that would probably be a better interface, you can already do it with `networking.wireless.allowAuxiliaryImperativeNetworks`. If you want to hide more that just passwords you shuld enable that and put your secrets in /etc/wpa_supplicant.conf. The network blocks from that file will be loaded in addition to the generated configuration from NixOS.
