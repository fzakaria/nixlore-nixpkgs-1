From: "Patricol" <Patricol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpa_supplicant secretsFile changes wrt special characters
Date: Tue, 17 Sep 2024 21:47:19 +0000
Message-ID: <342140.c2356993445@nixpkgs.nixlore.dev>
In-Reply-To: <342140@nixpkgs.nixlore.dev>
References: <342140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342140#issuecomment-2356993445
X-GitHub-Login: Patricol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

double quote meaning `"` on each side, right? Not `''` or `""` on each side? If the former; then it won't work for me, because enclosing in `""` brings the length to 65; which breaks things with a length error.

It would be amusing if that actually works for others with shorter passwords; so there's even more processing that happens after that processing; and between them the psk can be rejected based on length even though the length can be changed by later processing.



Edit: Suspicion confirmed:
`psk_ssid=""1234567890123456789012345678901234567890123456789012345678901234567890#blah""` gives `Unexpected PSK length 72`.
`psk_ssid=''1234567890123456789012345678901234567890123456789012345678901234567890#blah''` gives `Unexpected PSK length 72`.
