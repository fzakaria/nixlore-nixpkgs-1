From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fluffychat: 1.27.0 -> 2.0.0
Date: Sat, 28 Jun 2025 09:24:45 +0000
Message-ID: <419632.rc2173184998@nixpkgs.nixlore.dev>
In-Reply-To: <419632.rc2164776220@nixpkgs.nixlore.dev>
References: <419632@nixpkgs.nixlore.dev> <419632.rc2164776220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419632#discussion_r2173184998
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rust-vendor-src.nix b/pkgs/development/compilers/rust/rust-vendor-src.nix
> @@ -0,0 +1,6 @@
> +{ runCommand, rustc }:
> +
> +runCommand "rust-vendor-src" { } ''
> +  tar --strip-components=1 -xzf ${rustc.src}
> +  mv vendor $out

I think rust-analyzer and kernel are also not building std, they just extract definitions from `rustLibSrc`. I'm not familiar with rust so that's all I can get.
