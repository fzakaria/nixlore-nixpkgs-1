From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchZip: add repack option
Date: Sat, 24 Feb 2024 20:42:25 +0000
Message-ID: <291178.rc1501695237@nixpkgs.nixlore.dev>
In-Reply-To: <291178.patch.61f492c33a41@nixpkgs.nixlore.dev>
References: <291178@nixpkgs.nixlore.dev> <291178.patch.61f492c33a41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291178#discussion_r1501695237
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchzip/default.nix b/pkgs/build-support/fetchzip/default.nix
> @@ -70,8 +77,17 @@ fetchurl ({
>      '') + ''
>        ${postFetch}
>        ${extraPostFetch}
> +    '' + (if (repack == true) then ''

use `lib.optionalString` instead.
