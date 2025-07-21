From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aliases: warnOnInstantiate all aliases if `config.warnAliases=true`
Date: Mon, 21 Jul 2025 06:32:37 +0000
Message-ID: <414658.c3095419459@nixpkgs.nixlore.dev>
In-Reply-To: <414658@nixpkgs.nixlore.dev>
References: <414658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414658#issuecomment-3095419459
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a very welcome change in behavior, but I think it needs to be a bit bolder, so that it can avoid complicated workarounds.
What if an alias definition looked like this?

```nix
let inherit (pkgs) handleAlias;
#...

foo = handleAlias { old = "foo"; new = "bar"; value = bar; release = 2511; };
```

Then `handleAlias` is defined in a scope where it can access the required context like `config` to make a decision, and the call contains all the info in an explicit way, without having to smuggle or override anything.

Speaking of smuggling ;), I've snuck a `release` attr in there that you could use to control when warnings are activated, perhaps using `lib.oldestSupportedReleaseIsAtLeast`.
