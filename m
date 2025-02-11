From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/rss-bridge: fix pool, add package, add webserver + test
Date: Tue, 11 Feb 2025 22:34:28 +0000
Message-ID: <379189.rc1951701722@nixpkgs.nixlore.dev>
In-Reply-To: <379189.patch.3cade1b5aca8@nixpkgs.nixlore.dev>
References: <379189@nixpkgs.nixlore.dev> <379189.patch.3cade1b5aca8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379189#discussion_r1951701722
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rss-bridge.nix b/nixos/modules/services/web-apps/rss-bridge.nix
> @@ -40,27 +60,30 @@ in
>  
>        user = mkOption {
>          type = types.str;
> -        default = "nginx";
> +        default = cfg.webserver or "rss-bridge";

i don't think it works like that
the or operator only works on not defined attributes
```
nix-repl> a = {a = null;}
nix-repl> a.a or "hello"
null
nix-repl> a.b or "hello"
"hello"
```
