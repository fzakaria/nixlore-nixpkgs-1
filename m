From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gotosocial: 0.14.2 -> 0.15.0
Date: Sun, 14 Apr 2024 07:33:18 +0000
Message-ID: <303321.c2053946584@nixpkgs.nixlore.dev>
In-Reply-To: <303321@nixpkgs.nixlore.dev>
References: <303321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303321#issuecomment-2053946584
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does it make sense to run our check tests somehow with something temporary on the filesystem?

I think it should be fine if it doesn't write anything to the `$out`. Something like this should do the trick:
```nix
env = {
  GTS_DB_TYPE = "sqlite";
  GTS_DB_ADDRESS = "/tmp/test_gotosocial.db";
};
```
