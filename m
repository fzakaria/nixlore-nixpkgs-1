From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dovecot: fix sieve script config generation
Date: Mon, 29 Jan 2024 16:31:15 +0000
Message-ID: <284749.rc1469862282@nixpkgs.nixlore.dev>
In-Reply-To: <284749.patch.522d660f2512@nixpkgs.nixlore.dev>
References: <284749@nixpkgs.nixlore.dev> <284749.patch.522d660f2512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284749#discussion_r1469862282
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -14,7 +14,7 @@ let
>    baseDir = "/run/dovecot2";
>    stateDir = "/var/lib/dovecot";
>  
> -  sieveScriptSettings = mapAttrs' (to: from: nameValuePair "sieve_${to}" "${stateDir}/sieve/${from}") cfg.sieve.scripts;
> +  sieveScriptSettings = mapAttrs' (to: from: nameValuePair "sieve_${to}" "${stateDir}/sieve/${to}") cfg.sieve.scripts;

```suggestion
  sieveScriptSettings = mapAttrs' (to: _: nameValuePair "sieve_${to}" "${stateDir}/sieve/${to}") cfg.sieve.scripts;
```

Let's silence the second argument to not let people think this is a mistake.
