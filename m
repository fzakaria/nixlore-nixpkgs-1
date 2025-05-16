From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mkspiffs: add Darwin support, modernize derivation
Date: Fri, 16 May 2025 13:16:18 +0000
Message-ID: <401924.rc2093031510@nixpkgs.nixlore.dev>
In-Reply-To: <401924.rc2092546947@nixpkgs.nixlore.dev>
References: <401924@nixpkgs.nixlore.dev> <401924.rc2092546947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401924#discussion_r2093031510
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/mkspiffs/default.nix b/pkgs/tools/filesystems/mkspiffs/default.nix
> @@ -2,41 +2,59 @@
> [...]
>  
>    makeFlags = [
> -    "VERSION=${version}"
> +    "VERSION=${finalAttrs.version}"
>      "SPIFFS_VERSION=unknown"
>    ];
>  
> +  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;

Thanks for not letting the nit be a blocker. Fixed in https://github.com/NixOS/nixpkgs/pull/407624 .
