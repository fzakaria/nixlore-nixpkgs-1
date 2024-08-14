From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ups: run upsmon as non-root user "nutmon" by default
Date: Wed, 14 Aug 2024 06:16:58 +0000
Message-ID: <318630.c2287940230@nixpkgs.nixlore.dev>
In-Reply-To: <318630@nixpkgs.nixlore.dev>
References: <318630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318630#issuecomment-2287940230
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @yodaldevoid: Do you have a working config with non-root user?
> 
> Yes, on stable you can use `lib.mkForce` to force the setting. e.g.
> 
> ```
> power.ups.upsmon.settings.RUN_AS_USER = lib.mkForce config.users.users.nutmonitor.name;
> ```

So there's no permission errors resulting from that? I assumed it was running as root for a reason (permissions). If it's that easy to run as non-root, why don't we create that "nutmonitor" user in NixOS by default and have everyone use that? What's the use case for users to be able to run NUT as arbitrary user?
