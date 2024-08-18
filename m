From: "aos" <aos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustlings: init at 6.2.0
Date: Sun, 18 Aug 2024 01:35:24 +0000
Message-ID: <334610.rc1720869726@nixpkgs.nixlore.dev>
In-Reply-To: <334610.rc1720847735@nixpkgs.nixlore.dev>
References: <334610@nixpkgs.nixlore.dev> <334610.rc1720847735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334610#discussion_r1720869726
X-GitHub-Login: aos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustlings/package.nix b/pkgs/by-name/ru/rustlings/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    pkg-config
> +    makeWrapper
> +  ];
> +
> +  buildInputs = [
> +    cargo
> +    rustc
> +    clippy

Yeah they do - but looks like rustlings also requires that you have cargo, rust, and clippy in your path when you run it. Is there a way to get the same versions of cargo, rust, and clippy out of `buildRustPackage` and then place them in `wrapProgram` (maybe with `--suffix-each`)?
