From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: systemd-resolved Detected conflict on hostname
Date: Sun, 01 Jun 2025 04:21:41 +0000
Message-ID: <412777.c2926467368@nixpkgs.nixlore.dev>
In-Reply-To: <412777@nixpkgs.nixlore.dev>
References: <412777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412777#issuecomment-2926467368
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I think I worked it out, I suspect the following two options are incompatible.

```
services.avahi.enable = true;
services.resolved.enable = true;
```

I have a program that requires systemd-resolved, so I enabled that but didn't realize I needed to turn off avahi.

But unfortunately, looks like cups autodiscovery requires avahi :-(
