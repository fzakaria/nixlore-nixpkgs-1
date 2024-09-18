From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpa_supplicant secretsFile changes wrt special characters
Date: Wed, 18 Sep 2024 12:56:15 +0000
Message-ID: <342140.c2358397521@nixpkgs.nixlore.dev>
In-Reply-To: <342140@nixpkgs.nixlore.dev>
References: <342140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342140#issuecomment-2358397521
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm the behaviour is indeed inconsistent. The problem appears to be due to the reuse of the code that parses wpa_supplicant.conf for loading the passwords. I guess they just did not think it through, also the format of this file is also not documented anywhere.

I have a fix in https://github.com/NixOS/nixpkgs/pull/342792 if you want to test. I tried the most insane passphrase and it works fine.
