From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware: use mkEnableOption
Date: Sun, 22 Oct 2023 19:56:06 +0000
Message-ID: <262565.c1774184498@nixpkgs.nixlore.dev>
In-Reply-To: <262565@nixpkgs.nixlore.dev>
References: <262565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262565#issuecomment-1774184498
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemu

> `mkEnableOption "foo" // { description = "whatever"; }`

That pattern won't find typos, unlike `mkOption`.
I'm sure this particular PR is fine, and maybe it's not a big deal, but things like that can waste a lot of time when people don't see why their code has no effect.

@bjornfor 

`mkBoolOption` doesn't convey that it's disabled by default.
Perhaps we could make `mkEnableOption { foo = bar; }` translate to `mkOption ({ type = bool; default = false; } // { foo = bar; }`?

```nix
mkEnableOption {
  description = "Enable the combobulation service. See the [setup guide](https://example.com/combobulation-service/setup).";
  # default, defaultText, etc, as needed, and as accepted by mkOption
}
```
