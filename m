From: "Patricol" <Patricol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpa_supplicant secretsFile changes wrt special characters
Date: Tue, 17 Sep 2024 22:28:57 +0000
Message-ID: <342140.c2357043209@nixpkgs.nixlore.dev>
In-Reply-To: <342140@nixpkgs.nixlore.dev>
References: <342140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342140#issuecomment-2357043209
X-GitHub-Login: Patricol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If the value after the `=` is double quoted it's an passphrase (between 8 and 64 ASCII characters), if not it's a raw PSK (64 hex digits).

Is that consistent with `psk_ssid="1234567890123456789012345678901234567890123456789012345678901234"` erroring with `Unexpected PSK length 66`? If the quotes just cause the value to be interpreted as a passphrase; they shouldn't be counted against the maximum length.

Also:
> If the value after the = is [not] double quoted it's [...] a raw PSK (64 hex digits).

isn't consistent with other non-#-containing passwords succeeding with the `psk_ssid=PASSWORD` format.
