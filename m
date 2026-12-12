From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sub: init at 2.3.1
Date: Sat, 12 Dec 2026 11:38:32 +0000
Message-ID: <601219.rc4898325494@nixpkgs.nixlore.dev>
In-Reply-To: <601219.patch.df267b1a7e02@nixpkgs.nixlore.dev>
References: <601219@nixpkgs.nixlore.dev> <601219.patch.df267b1a7e02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601219#discussion_r4898325494
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212113832.vNidlKYUVsSVtJsVu6TBUytDbZnn-2o0fq9CMJH8ovs@z>

> diff --git a/pkgs/by-name/su/sub/package.nix b/pkgs/by-name/su/sub/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "juanibiapina";
> +    repo = "sub";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-iE8b912YGlJ3ibezxScrc9T0up7jVjECPWtbr0edIuo=";
> +  };
> +
> +  cargoHash = "sha256-xssWBuVJceVzP60cg2ONtJ8Q4QQI5RRu+DHf2LCkNAE=";

This is equivalent to a `Cargo.lock`. Typically, if a package doesn't include a `Cargo.lock` file, you have to switch to using `cargolock.lockFile`. What happens under the hood is not trivial. Essentially, the process takes the entire crate, retrieves all dependencies via the `Cargo.lock`, places them into a fixed derivation output, generates a hash for that output, and compares it against the `cargoHash`. In other words, `cargoHash` asserts: "Your package already contains a `Cargo.lock`, and we can definitively prove that nothing was corrupted during the download." Stick with `cargoHash`! :D It’s more secure.
