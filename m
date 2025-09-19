From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshd: fewer empty lines in generated config
Date: Fri, 19 Sep 2025 13:49:18 +0000
Message-ID: <392527.rc2362960671@nixpkgs.nixlore.dev>
In-Reply-To: <392527.patch.7ebfdde615d6@nixpkgs.nixlore.dev>
References: <392527@nixpkgs.nixlore.dev> <392527.patch.7ebfdde615d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392527#discussion_r2362960671
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -825,37 +824,29 @@ in
> [...]
> -        AuthorizedKeysCommandUser ${cfg.authorizedKeysCommandUser}
> -      ''}
> -
> -      ${lib.flip lib.concatMapStrings cfg.hostKeys (k: ''
> -        HostKey ${k.path}
> -      '')}
> -    '';
> +        ++ lib.map (k: ''HostKey ${k.path}'') cfg.hostKeys

```suggestion
        ++ lib.map (k: "HostKey ${k.path}") cfg.hostKeys
```
