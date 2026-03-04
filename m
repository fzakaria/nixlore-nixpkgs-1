From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/crashdump: Add option to pass architecture options to crashdump
Date: Wed, 04 Mar 2026 01:34:51 +0000
Message-ID: <377370.rc2881341298@nixpkgs.nixlore.dev>
In-Reply-To: <377370.patch.03eb498db589@nixpkgs.nixlore.dev>
References: <377370@nixpkgs.nixlore.dev> <377370.patch.03eb498db589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377370#discussion_r2881341298
X-GitHub-Login: SuperSandro2000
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

Should we not move the default to here and document it?
