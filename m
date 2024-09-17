From: "Patricol" <Patricol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpa_supplicant secretsFile changes wrt special characters
Date: Tue, 17 Sep 2024 22:44:25 +0000
Message-ID: <342140.c2357058843@nixpkgs.nixlore.dev>
In-Reply-To: <342140@nixpkgs.nixlore.dev>
References: <342140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342140#issuecomment-2357058843
X-GitHub-Login: Patricol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`psk_ssid=RAW_64_CHAR_PSK_FROM_WPA_PASSPHRASE` works.

Thank you @rnhmjoj for the raw PSK mention; I didn't know that specifying that was an option. It's not ideal, but it's not like my SSID changes frequently, so it'll work.

We need to add a line about this in the option description though; warning people to use a raw PSK from `wpa_passphrase` if they believe symbols like `#` are giving them problems; in the deprecation error message and the descriptions for `networking.wireless.networks.SSID.pskRaw` and `networking.wireless.secretsFile`.

The `networking.wireless.networks.SSID.pskRaw` description mentions providing either raw hex psk or ext:key; worth explicitly saying that the secret at ext:key can be either passphrase or raw hex psk.

The `networking.wireless.secretsFile` description shows an example raw psk, but doesn't mention them directly enough for noobs like me to realize that's not just a long password.

P.S.

Honorable mention for craziest idea goes to me trying to insert a null character right before the closing quote to fix the almost-functional horror that is:
`networking.wireless.networks.SSID.pskRaw` = `ext:\"psk_ssid`
and
`"psk_ssid=1234567890123456789012345678901234567890123456789012345678901234567890#blah"`
giving `Unexpected PSK length 76`.
