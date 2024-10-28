From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssldump: 1.7 -> 1.8-unstable-2024-10-16; fix darwin
Date: Mon, 28 Oct 2024 16:37:23 +0000
Message-ID: <351841.rc1819391289@nixpkgs.nixlore.dev>
In-Reply-To: <351841.rc1819382836@nixpkgs.nixlore.dev>
References: <351841@nixpkgs.nixlore.dev> <351841.rc1819382836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351841#discussion_r1819391289
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ssldump/default.nix b/pkgs/tools/networking/ssldump/default.nix
> @@ -30,9 +30,12 @@ stdenv.mkDerivation rec {
>      openssl
>    ];
>  
> -  prePatch = ''
> +  # fdatasync function prototype is needed for darwin as it exists but is not
> +  # declared in unistd.h

This was changed upstream: https://github.com/adulau/ssldump/commit/e5f2916b650252200c88374e8dc63b88db0613aa. Since they don’t seem to do releases on a regular basis and this package is already behind the latest tagged release, I suggest bumping to `1.8-unstable-…` instead.

https://www.postgresql.org/message-id/1673109.1610733352%40sss.pgh.pa.us suggests that this undocumented function may not actually function properly?
