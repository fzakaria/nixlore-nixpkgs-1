From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Enable MS-compatible secure boot with OVMF
Date: Tue, 30 Jan 2024 21:04:05 +0000
Message-ID: <284874.rc1471956377@nixpkgs.nixlore.dev>
In-Reply-To: <284874.rc1471866439@nixpkgs.nixlore.dev>
References: <284874@nixpkgs.nixlore.dev> <284874.rc1471866439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284874#discussion_r1471956377
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -256,6 +256,28 @@ rec {
>      # String to return if condition is true
>      string: if cond then string else "";
>  
> +  /* Like `optionalString`, but returns `null` if `cond` is false.

The use case makes sense, but I also think this should have a better name. Maybe `stringOrNull` could be good.
