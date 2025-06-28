From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fluffychat: 1.27.0 -> 2.0.0
Date: Sat, 28 Jun 2025 09:47:17 +0000
Message-ID: <419632.rc2173189256@nixpkgs.nixlore.dev>
In-Reply-To: <419632.rc2164776220@nixpkgs.nixlore.dev>
References: <419632@nixpkgs.nixlore.dev> <419632.rc2164776220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419632#discussion_r2173189256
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

> Can do it in one go:
> 
> ```
> mkdir $out
> tar --strip-components=2 -xzf ${rustc.src}/vendor
> ```

Didn't use this one because we need to get path prefix inside tarball first, which is a little bit of hassle
