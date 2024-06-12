From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Laptop enters suspend even when in use
Date: Wed, 12 Jun 2024 19:48:10 +0000
Message-ID: <318397.c2163782948@nixpkgs.nixlore.dev>
In-Reply-To: <318397@nixpkgs.nixlore.dev>
References: <318397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318397#issuecomment-2163782948
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ive done a little more digging into journalctl and it appears that systemd.logind is the one starting the suspensions with
```
systemd-logind[1041]: System idle. Will suspend now.
```

Even further:
It seems like loginctl IdleHint is always yes, no matter what is happening
