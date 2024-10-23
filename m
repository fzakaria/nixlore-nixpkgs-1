From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/transmission: improvements
Date: Wed, 23 Oct 2024 11:29:13 +0000
Message-ID: <350085.c2431808732@nixpkgs.nixlore.dev>
In-Reply-To: <350085@nixpkgs.nixlore.dev>
References: <350085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350085#issuecomment-2431808732
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@diniamo thanks for spotting this mistake, `type = with types; either str int` could be used for backward compatibility, and a [warning](https://github.com/NixOS/nixpkgs/blob/da466ad6602f7eff6c4ecfa78b3a1e5fb89886e9/nixos/modules/misc/assertions.nix#L21) can be added to issue a deprecation message of `int` for the next stable version (`nixos-25.05`) when `typeOf cfg.settings.umask == "string"`.
