From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Enable systemd-machine-id-commit.service
Date: Sun, 27 Oct 2024 16:44:22 +0000
Message-ID: <351151.c2440093577@nixpkgs.nixlore.dev>
In-Reply-To: <351151@nixpkgs.nixlore.dev>
References: <351151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351151#issuecomment-2440093577
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think maybe the original PR shouldn't have removed the 

```
: >> /etc/machine-id
```
line but instead it should've done something like:

```
[ -e /etc/machine-id ] || echo "uninitialized\n" >> /etc/machine-id
```


I think then all use-cases work?
