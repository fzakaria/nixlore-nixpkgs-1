From: "Patricol" <Patricol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpa_supplicant secretsFile changes wrt special characters
Date: Tue, 17 Sep 2024 20:26:02 +0000
Message-ID: <342140.c2356857419@nixpkgs.nixlore.dev>
In-Reply-To: <342140@nixpkgs.nixlore.dev>
References: <342140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342140#issuecomment-2356857419
X-GitHub-Login: Patricol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also broke for me.

Password starts with `$`, includes the symbols `!#$%&`, works if given directly as `networking.wireless.networks.SSID.psk` and is not escaped in the ext_password_backend file. (`networking.wireless.secretsFile`) Other networks without special characters in their passwords work correctly.

The error is `WPA: 4-Way Handshake failed - pre-shared key may be incorrect`; and debug logs suggest that `ext:` is working; WPA does grab the psk from the `ext_password_backend` file.

The format of the content of `networking.wireless.secretsFile` is:
```
psk_ssid=PASSWORD
```
The password is also 63 characters long, which causes a length-related error when I also tried `psk_ssid="PASSWORD"` as a sanity check. (`EXT PW: Unexpected PSK length 65 in external storage`)

Using `\` to escape the `$`s in the password was also not a fix; but did not trigger a length error, which means the `\` are being handled as special characters; which makes me think that other symbols are too.

`psk_ssid='PASSWORD'` also does not trigger a length error. This is definitely not actually taking the raw contents between `=` and `\n`; it's being processed somewhere.
