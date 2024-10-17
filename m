From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] greetd.tuigreet: add man page
Date: Thu, 17 Oct 2024 03:42:38 +0000
Message-ID: <349180.rc1804061522@nixpkgs.nixlore.dev>
In-Reply-To: <349180.patch.fc6f12b97848@nixpkgs.nixlore.dev>
References: <349180@nixpkgs.nixlore.dev> <349180.patch.fc6f12b97848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349180#discussion_r1804061522
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/greetd/tuigreet.nix b/pkgs/applications/display-managers/greetd/tuigreet.nix
> @@ -16,6 +18,14 @@ rustPlatform.buildRustPackage rec {
> [...]
>    cargoHash = "sha256-RkJjAmZ++4nc/lLh8g0LxGq2DjZGxQEjFOl8Yzx116A=";
> 
> +  nativeBuildInputs = [ scdoc ];
> +
> +  postInstall = ''
> +    mkdir -p $out/share/man/man1
> +
> +    scdoc < contrib/man/tuigreet-1.scd > $out/share/man/man1/tuigreet.1

Better to use `installManpage`, and add `installShellFiles` to `nativeBuildInputs`.
