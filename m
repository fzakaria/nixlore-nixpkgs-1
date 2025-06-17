From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Tue, 17 Jun 2025 10:42:03 +0000
Message-ID: <388463.rc2151938894@nixpkgs.nixlore.dev>
In-Reply-To: <388463.patch.0f3e6037500c@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.patch.0f3e6037500c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2151938894
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dovecot/generic.nix b/pkgs/by-name/do/dovecot/generic.nix
> @@ -0,0 +1,220 @@
> [...]
> +      "--with-bzlib"
> +      "--with-lz4"
> +      "--with-ldap"
> +      "--with-lucene"
> +      "--with-icu"
> +      "--with-textcat"
> +    ]
> +    ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [

Using `!=` on elaborated platforms is [discouraged](https://github.com/NixOS/nixpkgs/pull/380005) because they contain things that cannot always be checked for equality.

Most of the time, what you actually care about is whether the build platform can execute things meant for the host platform, so use [`canExecute`](https://github.com/NixOS/nixpkgs/blob/30d6978d25ba2348a9f4042a99fb8f3e10776c64/lib/systems/default.nix#L95-L97):

```suggestion
    ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
```

However if you _really_ do need an equality check, use [`lib.systems.equals`](https://github.com/NixOS/nixpkgs/blob/30d6978d25ba2348a9f4042a99fb8f3e10776c64/lib/systems/default.nix#L30-L48):

```suggestion
    ++ lib.optionals (!lib.systems.equals stdenv.hostPlatform stdenv.buildPlatform) [
```
