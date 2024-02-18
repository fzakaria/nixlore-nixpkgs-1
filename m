From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tailscale: add `state` option
Date: Sun, 18 Feb 2024 20:17:28 +0000
Message-ID: <289431.c1951434281@nixpkgs.nixlore.dev>
In-Reply-To: <289431@nixpkgs.nixlore.dev>
References: <289431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289431#issuecomment-1951434281
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried to implement the more flexible `state` option, but the module system is defeating me:
> 
> ` error: value is null while a set was expected`
> 
> I don't get it, please send help. 🙏

So if the value is null then just omit the `--state` flag so that it uses the tailscale default (use `lib.optionalString`). There actually is a PR (created around the same time) to add an option to pass extra flags so we'll likely want to merge these efforts.  #289386
