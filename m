From: "Patricol" <Patricol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpa_supplicant secretsFile changes wrt special characters
Date: Tue, 17 Sep 2024 20:49:45 +0000
Message-ID: <342140.c2356907855@nixpkgs.nixlore.dev>
In-Reply-To: <342140@nixpkgs.nixlore.dev>
References: <342140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342140#issuecomment-2356907855
X-GitHub-Login: Patricol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `\` to escape every symbol (`!#$%&`) also gives `WPA: 4-Way Handshake failed - pre-shared key may be incorrect` and not `EXT PW: Unexpected PSK length * in external storage`.

Using `\` to escape every single character gives `EXT PW: Unexpected PSK length [NUMBER] in external storage`; where NUMBER is hilariously way more than 64 and way less than 126. After some more experimentation, escaping `#` as `\#` comments out the rest of the password, but includes the `\` right before the `#` based on length. Can't make this shit up.
