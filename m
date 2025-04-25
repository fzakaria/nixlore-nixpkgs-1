From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Init grist core at 1.5.1
Date: Fri, 25 Apr 2025 16:53:00 +0000
Message-ID: <376176.c2830927609@nixpkgs.nixlore.dev>
In-Reply-To: <376176@nixpkgs.nixlore.dev>
References: <376176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376176#issuecomment-2830927609
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately there's still an issue when sandbox is enabled due to these lines in Grist: https://github.com/gristlabs/grist-core/blob/8d2ce5ed0d013ce1b08a90fa497a42f33cbd452a/sandbox/gvisor/run.py#L177-L191
> 
> This will result in the error `failed to load /usr/bin/python3: no such file or directory`, when using Grist through the web-interface

To be clear, this is grist core only checking /usr/bin/python3 and /usr/local/bin/python3? Shouldn't this be handled by:

```
          BindReadOnlyPaths = [
            "${cfg.package.pythonEnv}/bin:/usr/bin"
            "${cfg.package.pythonEnv}/lib:/usr/lib"
          ];
```

?
