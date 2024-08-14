From: "yodaldevoid" <yodaldevoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ups: run upsmon as non-root user "nutmon" by default
Date: Wed, 14 Aug 2024 00:05:35 +0000
Message-ID: <318630.c2287460297@nixpkgs.nixlore.dev>
In-Reply-To: <318630@nixpkgs.nixlore.dev>
References: <318630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318630#issuecomment-2287460297
X-GitHub-Login: yodaldevoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @yodaldevoid: Do you have a working config with non-root user?

Yes, on stable you can use `lib.mkForce` to force the setting. e.g.
```
power.ups.upsmon.settings.RUN_AS_USER = lib.mkForce config.users.users.nutmonitor.name;
```

After PR is merged, the `lib.mkForce` is no longer needed.
