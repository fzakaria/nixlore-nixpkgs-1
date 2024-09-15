From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpa_supplicant secretsFile changes wrt special characters
Date: Sun, 15 Sep 2024 23:02:41 +0000
Message-ID: <342140.c2351823937@nixpkgs.nixlore.dev>
In-Reply-To: <342140@nixpkgs.nixlore.dev>
References: <342140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342140#issuecomment-2351823937
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uhm, If your password has special characters, did you unescape them? 

Previously we used `environmentFile` for secrets, which is bound by the rules of `EnvironmentFile` setting of systemd, so some characters had to be escaped (see `EnvironmentFile=` from the `systemd.exec(5)` man page). `secretsFile` instead interprets any character literally.
