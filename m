From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veloren: init at 0.16.0
Date: Sun, 04 Aug 2024 22:48:18 +0000
Message-ID: <267239.rc1703409877@nixpkgs.nixlore.dev>
In-Reply-To: <267239.rc1700504251@nixpkgs.nixlore.dev>
References: <267239@nixpkgs.nixlore.dev> <267239.rc1700504251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267239#discussion_r1703409877
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/veloren/package.nix b/pkgs/by-name/ve/veloren/package.nix
> @@ -0,0 +1,127 @@
> [...]
> +  '');
> +in
> +
> +rustPlatform.buildRustPackage {
> +  pname = "veloren";
> +  inherit src version;
> +
> +  cargoLock.lockFile = ./Cargo.lock;

Here's what the [manual](https://nixos.org/manual/nixpkgs/stable/#compiling-rust-applications-with-cargo) says:

> Exception: If the application has cargo git dependencies, the cargoHash/cargoSha256 approach will not work, and you will need to copy the Cargo.lock file of the application to nixpkgs and continue with the next section for specifying the options of the cargoLock section.

So, that's why I had to include the lock file.
