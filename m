From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ryzen_smu: init at 0.1.5, ryzen_monitor_ng: init at 2.0.5
Date: Thu, 28 Dec 2023 01:32:29 +0000
Message-ID: <271342.c1870737268@nixpkgs.nixlore.dev>
In-Reply-To: <271342@nixpkgs.nixlore.dev>
References: <271342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271342#issuecomment-1870737268
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ryzen_monitor_ng` has even more forks with useful patches: https://github.com/plasmin/ryzen_monitor_ng

`ryzen_monitor_ng` needs the PM table to be explicitly defined for each processor. You might be able to get it to work with 


```
sudo ryzen_monitor -f 0x380805
```

This will force it to use the 5900x PM table, which is almost certainly wrong : )

Adding the PM table for Phoenix will require a PR to `ryzen_monitor_ng`.
