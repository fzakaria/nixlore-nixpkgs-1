From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kdlfmt: 0.1.0 -> 0.1.2, modernize, adopt
Date: Sun, 22 Jun 2025 02:26:18 +0000
Message-ID: <418449.rc2160203151@nixpkgs.nixlore.dev>
In-Reply-To: <418449.patch.2b6e4190c0b6@nixpkgs.nixlore.dev>
References: <418449@nixpkgs.nixlore.dev> <418449.patch.2b6e4190c0b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418449#discussion_r2160203151
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kd/kdlfmt/package.nix b/pkgs/by-name/kd/kdlfmt/package.nix
> @@ -2,28 +2,56 @@
> [...]
> -  cargoHash = "sha256-xoOnFJqDucg3fUDx5XbXsZT4rSjZhzt5rNbH+DZ1kGA=";
> +  cargoHash = "sha256-TwZ/0G3lTCoj01e/qGFRxJCfe4spOpG/55GKhoI0img=";
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  postInstall = lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) (
> +    let
> +      emulator = stdenv.hostPlatform.emulator buildPackages;

is using an emulator really required here? the conclusion of https://github.com/NixOS/nixpkgs/issues/308283 seemed to be that an emulator shouldn't be used unless absolutely required.
