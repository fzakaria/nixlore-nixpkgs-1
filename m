From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot: add missing dependencies
Date: Tue, 11 Mar 2025 06:27:48 +0000
Message-ID: <388678.rc1988489230@nixpkgs.nixlore.dev>
In-Reply-To: <388678.patch.cb4f85ad0c01@nixpkgs.nixlore.dev>
References: <388678@nixpkgs.nixlore.dev> <388678.patch.cb4f85ad0c01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388678#discussion_r1988489230
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/dovecot/default.nix b/pkgs/servers/mail/dovecot/default.nix
> @@ -38,15 +48,20 @@ stdenv.mkDerivation rec {
> [...]
>  
>    nativeBuildInputs = [
> +    flex
> +    bison
>      perl
>      pkg-config
> -  ];
> +  ] ++ lib.optional (stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isDarwin) rpcsvc-proto;

```suggestion
  ] ++ lib.optionals (stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isDarwin) [ rpcsvc-proto ];
```
