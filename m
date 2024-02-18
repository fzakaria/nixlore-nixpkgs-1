From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tailscale: add `state` option
Date: Sun, 18 Feb 2024 21:56:56 +0000
Message-ID: <289431.c1951457264@nixpkgs.nixlore.dev>
In-Reply-To: <289431@nixpkgs.nixlore.dev>
References: <289431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289431#issuecomment-1951457264
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you check the diff? That's indeed what I tried to do.
> 
> I'll take a look at #289386. While I wouldn't mind having a specific flag, it may be redundant with that PR.

Apologies, read it too fast. The issue was null isn't a type. And Nix doesn't have regex groups like '\s` either but I think this works:
```
with lib.types; oneOf [
     lib.types.path
     (strMatching "^arn:aws:ssm:[^[:space:]]+$")
     (strMatching "^kube:[^[:space:]]+$")
     (enum [ "mem:" null ])
];
```

I don't think it hurts to have the specific flag and `extraDaemonFlags` as long as they work well together.
