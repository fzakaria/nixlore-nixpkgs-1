From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mkspiffs: add Darwin support, modernize derivation
Date: Sat, 26 Apr 2025 09:49:17 +0000
Message-ID: <401924.rc2061247260@nixpkgs.nixlore.dev>
In-Reply-To: <401924.rc2061241586@nixpkgs.nixlore.dev>
References: <401924@nixpkgs.nixlore.dev> <401924.rc2061241586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401924#discussion_r2061247260
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/mkspiffs/default.nix b/pkgs/tools/filesystems/mkspiffs/default.nix
> @@ -7,36 +7,44 @@
> [...]
> -    "VERSION=${version}"
> +    "VERSION=${finalAttrs.version}"
>      "SPIFFS_VERSION=unknown"
>    ];
>  
> +  checkPhase = ''
> +    make test
> +  '';

Whoops, you're right. Removed.
