From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cosh: init at unstable-2024-01-27
Date: Mon, 26 Feb 2024 22:16:15 +0000
Message-ID: <290513.rc1503381348@nixpkgs.nixlore.dev>
In-Reply-To: <290513.patch.520f54bb47e5@nixpkgs.nixlore.dev>
References: <290513@nixpkgs.nixlore.dev> <290513.patch.520f54bb47e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290513#discussion_r1503381348
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosh/package.nix b/pkgs/by-name/co/cosh/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  nativeBuildInputs = [ pkg-config rustPlatform.bindgenHook ];
> +  buildInputs = [ openssl ];
> +
> +  cargoPatches = [ ./cargo-lock.patch ];
> +
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;
> +  };

```suggestion
  cargoLock.lockFile = ./Cargo.lock;

  postPatch = ''
    ln -s ${./Cargo.lock} Cargo.lock
  '';
```
cargo-lock.patch can be removed.
