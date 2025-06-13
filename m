From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] scx.full: 1.0.12 -> 1.0.13
Date: Fri, 13 Jun 2025 06:02:29 +0000
Message-ID: <416262.rc2144267518@nixpkgs.nixlore.dev>
In-Reply-To: <416262.rc2144197945@nixpkgs.nixlore.dev>
References: <416262@nixpkgs.nixlore.dev> <416262.rc2144197945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416262#discussion_r2144267518
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/scx/scx_rustscheds.nix b/pkgs/os-specific/linux/scx/scx_rustscheds.nix
> @@ -58,7 +58,7 @@ rustPlatform.buildRustPackage {
>      "zerocallusedregs"
>    ];
>  
> -  # Enable this when default kernel in nixpkgs is 6.12+
> +  # compat::tests::{test_ksym_exists,test_read_enum,test_struct_has_field} fail if true

I just looked into it, skipping them revealed more failing tests: `cpumask` and `topology`. I will change this to skip them alongside the 3 mentioned in the comment.
