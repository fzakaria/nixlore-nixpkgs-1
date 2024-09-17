From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpa_supplicant secretsFile changes wrt special characters
Date: Tue, 17 Sep 2024 22:22:15 +0000
Message-ID: <342140.c2357036397@nixpkgs.nixlore.dev>
In-Reply-To: <342140@nixpkgs.nixlore.dev>
References: <342140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342140#issuecomment-2357036397
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is active (meaning it comments out the rest of the psk), whether escaped with \ or not, unless enclosed in ""; but the "" are still treated literally.

You're overcomplicating it: it's just parsing the line as if it were in the configuration file. If the value after the `=` is double quoted it's an passphrase (between 8 and 64 ASCII characters), if not it's a raw PSK (64 hex digits).
