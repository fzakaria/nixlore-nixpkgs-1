From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [RFC 140 2a] `pkgs/by-name`: Enforce for new packages
Date: Tue, 09 Jan 2024 22:34:38 +0000
Message-ID: <275539.rc1446691169@nixpkgs.nixlore.dev>
In-Reply-To: <275539.rc1446678541@nixpkgs.nixlore.dev>
References: <275539@nixpkgs.nixlore.dev> <275539.rc1446678541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275539#discussion_r1446691169
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/ratchet.rs b/pkgs/test/nixpkgs-check-by-name/src/ratchet.rs
> @@ -22,27 +23,41 @@ impl Nixpkgs {
> [...]
>              }),
>          )
>      }
>  }
>  
> -/// The ratchet value for a single package in `pkgs/by-name`
> -pub struct Package {
> +/// The ratchet value for a single attribute

Oh yeah it's actually still just packages here. I switched the `eval.rs` code from packages -> attributes because it now handles non-package attributes, but that doesn't apply here, will changed back!
