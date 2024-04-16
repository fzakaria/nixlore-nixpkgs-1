From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/shadowsocks: ensure password be set
Date: Tue, 16 Apr 2024 08:47:20 +0000
Message-ID: <303890.rc1566985617@nixpkgs.nixlore.dev>
In-Reply-To: <303890.patch.c2c632ff310b@nixpkgs.nixlore.dev>
References: <303890@nixpkgs.nixlore.dev> <303890.patch.c2c632ff310b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303890#discussion_r1566985617
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/shadowsocks.nix b/nixos/modules/services/networking/shadowsocks.nix
> @@ -136,10 +136,16 @@ in
> [...]
> -        message = "Cannot use both password and passwordFile for shadowsocks-libev";
> -      };
> +    assertions = [
> +      {
> +        # xor, make sure either password or passwordFile be set.
> +        # shadowsocks-libev not support plain/none encryption method
> +        # which indicated that password must set.
> +        assertion = let noPasswd = cfg.password == null; noPasswdFile = cfg.passwordFile != null;

This should be:
```suggestion
        assertion = let noPasswd = cfg.password == null; noPasswdFile = cfg.passwordFile == null;
```
right?
