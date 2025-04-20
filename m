From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/direnv: fix silent option
Date: Sun, 20 Apr 2025 08:17:37 +0000
Message-ID: <398717.c2817057502@nixpkgs.nixlore.dev>
In-Reply-To: <398717@nixpkgs.nixlore.dev>
References: <398717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398717#issuecomment-2817057502
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, Gerg, I found out what else you forgot: since the variables are gone, `cfg.silent` is no longer checked against. I'm thinking of two things:
1. just apply the toml option instead
```nix
settings = lib.mkIf cfg.silent {
  global.log_format = "-";
};
```
2. use smth from `lib/modules.nix` and make a warning for `direnv.silent`
