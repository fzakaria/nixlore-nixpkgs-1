From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware: use mkEnableOption
Date: Sun, 22 Oct 2023 23:24:46 +0000
Message-ID: <262565.c1774229641@nixpkgs.nixlore.dev>
In-Reply-To: <262565@nixpkgs.nixlore.dev>
References: <262565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262565#issuecomment-1774229641
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That pattern won't find typos, unlike `mkOption`.

`mkOption` typo checks, never knew. Neat! Revised pattern:
```Nix
mkEnableOption "foo" // mkOption {
  default = true;
}
```
> Perhaps we could make `mkEnableOption { foo = bar; }` translate to `mkOption ({ type = bool; default = false; } // { foo = bar; }`?

Another important aspect of `mkEnableOption` is that it standardises the description. Without it, we'd have 100 different wordings for "this enables \<thing\>" in enable options. With `mkEnableOption`, you don't need to care about how to word the description because you only need to provide \<thing\>.
