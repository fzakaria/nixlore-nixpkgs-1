From: "nikamarisa" <nikamarisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-run0: PAM failure after successful auth
Date: Wed, 04 Dec 2024 06:51:01 +0000
Message-ID: <361592.c2516342739@nixpkgs.nixlore.dev>
In-Reply-To: <361592@nixpkgs.nixlore.dev>
References: <361592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361592#issuecomment-2516342739
X-GitHub-Login: nikamarisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `security.pam.services.systemd-run0 = {};` does fix the issue.

Though i don't know enough about PAM or systemd to say if it would be better to set `{setEnvironment = true; pamMount = false;}` instead, which are the existing values for `security.pam.services.systemd-user`.

`run0` works with either.
