From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] sourcehut.*: update
Date: Tue, 06 May 2025 08:55:03 +0000
Message-ID: <404203.c2853772691@nixpkgs.nixlore.dev>
In-Reply-To: <404203@nixpkgs.nixlore.dev>
References: <404203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404203#issuecomment-2853772691
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the great work!

Especially being able to drop all the overrides is nice.

But the NixOS tests still fail with
```
machine # [  349.004468] systemd[1]: Started sourcehut build.sr.ht-api service.
machine # [  352.112882] builds.sr.ht-api[2330]: 2025/05/06 08:25:06 Loaded config from config.ini
machine # [  352.188599] builds.sr.ht-api[2330]: 2025/05/06 08:25:07 Invalid sr.ht::redis-host in config.ini: invalid connection URL scheme: unix
machine # [  352.268507] systemd[1]: build.sr.ht-api.service: Main process exited, code=exited, status=1/FAILURE
machine # [  352.288269] systemd[1]: build.sr.ht-api.service: Failed with result 'exit-code'.
```

At least builds.sr.ht needs [core-go commit 6ba248d8b](https://git.sr.ht/~sircmpwn/core-go/commit/6ba248d8be1b8406d106daa4cae13f0c810bae30) for redis unix sockets to work. 

I guess we can patch the core-go dependency by overriding [`goModules`](https://nixos.org/manual/nixpkgs/unstable/#buildGoModule-goModules-override)?
