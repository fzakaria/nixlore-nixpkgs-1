From: "voronind-com" <voronind-com@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zapret: extra features
Date: Sat, 23 Nov 2024 05:01:07 +0000
Message-ID: <356339.c2495315257@nixpkgs.nixlore.dev>
In-Reply-To: <356339@nixpkgs.nixlore.dev>
References: <356339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356339#issuecomment-2495315257
X-GitHub-Login: voronind-com
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As for `--ipset` option there's also`--ipset-exclude`. We already occupied the `whitelist` and `blacklist` option names. So we have a few options:

1. Theoretically we could detect IP addresses in them and move to a different list. Tho I have no idea how to implement that, but I could try.
2. Create `filterMode` option with values `domain` and `ip`. But this disallows using both. I'm unsure whether Zapret even supports using both at the same time. But better not to block ourselves just in case upstream implements that.
3. Straightforward creation of a new pair: `ipwhitelist` and `ipblacklist` or something like that. This would theoretically allow the usage of both filters. But what if Zapret does not support using both? Then we'll need to control that somehow, likely with an assertion.
4. ???

@Nishimara what do you think? `ipset` is the same as `blacklist` and `whitelist` but for IP addresses instead of domains. Should we even support using ip addresses or that falls out of simple use cases?
