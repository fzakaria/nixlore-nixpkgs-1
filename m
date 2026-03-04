From: "giomf" <giomf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/crashdump: Add option to pass architecture options to crashdump
Date: Wed, 04 Mar 2026 19:34:00 +0000
Message-ID: <377370.rc2885683365@nixpkgs.nixlore.dev>
In-Reply-To: <377370.rc2881341298@nixpkgs.nixlore.dev>
References: <377370@nixpkgs.nixlore.dev> <377370.rc2881341298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377370#discussion_r2885683365
X-GitHub-Login: giomf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/crashdump.nix b/nixos/modules/misc/crashdump.nix
> @@ -45,19 +45,36 @@ in
>              Parameters that will be passed to the kernel kexec-ed on crash.
>            '';
>          };
> +        architectureOptions = lib.mkOption {
> +          type = lib.types.listOf lib.types.str;
> +          default = [ ];

It was there in the first place but was not possible due to the conditional semantic.
Architecture specific defaults would be nice!
