From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: optional formatting of Caddyfile
Date: Mon, 22 Jan 2024 00:15:22 +0000
Message-ID: <266145.c1902818275@nixpkgs.nixlore.dev>
In-Reply-To: <266145@nixpkgs.nixlore.dev>
References: <266145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266145#issuecomment-1902818275
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that some post-processing it usually better than none.

The issue here is that `fmt` is completely worthless for validation (because `fmt` does `exit(0)` even with absolute garbage as input).

We cannot use `adapt` or `validate`, because there are configurations that may want to inject and load local file contents into the resulting/internal json.

E.g. the `tls` directive with `[<cert_file> <key_file>]` or potentially upcoming Caddyfile features like https://github.com/caddyserver/caddy/pull/5463.

All `fmt` really does for us is hiding away the
```
WARN	Caddyfile input is not formatted; run 'caddy fmt --overwrite' to fix inconsistencies	{"adapter": "caddyfile", "file": "Caddyfile", "line": 2}
```
warning if someone uses anything but a properly formatted and manually specified Caddyfile via `services.caddy.caddyFile`.

So I am still in favor of simply removing the `fmt` step altogether.

> As for not pinging a maintainer… how do I find the module maintainer? I asked about this in matrix, got an inconclusive response, figured I should do some testing of the actual pr (rather than the overridden module I've been using) and then didn't come back to it.

Yeah, sorry. I could have put it more nicely. This is a pretty rough edge in nixpkgs that needs improving. And our onboarding it shit.
I did not mean to offend you. I just wanted to share why (I think) no one reviewed your PR yet.

Usually a module lists some maintainers in `meta.maintainers` within the nix file itself. This is currently missing from `nixos/caddy`. We should probably do this for `nixos/caddy` in some future PR :)

Finally, due to the time passed and the back and forth, I totally get if you lost interest by now.
If so, I can take it from here and would credit/mention you as co-author.

PS: heredocs support in `fmt` is being worked on: https://github.com/caddyserver/caddy/pull/6056
