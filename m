From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rerun: 0.13.0 -> 0.18.2
Date: Thu, 15 Aug 2024 16:01:28 +0000
Message-ID: <334854.rc1718617671@nixpkgs.nixlore.dev>
In-Reply-To: <334854.rc1718617003@nixpkgs.nixlore.dev>
References: <334854@nixpkgs.nixlore.dev> <334854.rc1718617003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334854#discussion_r1718617671
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rerun/package.nix b/pkgs/by-name/re/rerun/package.nix
> @@ -18,113 +19,130 @@
> [...]
> +    dir = "${src}";
> +    sha256 = "sha256-e4mlaJehWBymYxJGgnbuCObVlqMlQSilZ8FljG9zPHY=";
> +  };
> +in
> +(makeRustPlatform {
> +  cargo = rust;
> +  rustc = rust;
> +}).buildRustPackage

Actually, you _can't_ use fenix in Nixpkgs like this.  It's IFD, which is not allowed by Hydra.
