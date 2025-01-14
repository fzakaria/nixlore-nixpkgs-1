From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rattler-build: 0.33.1 -> 0.34.1
Date: Tue, 14 Jan 2025 07:34:24 +0000
Message-ID: <373448.rc1914367043@nixpkgs.nixlore.dev>
In-Reply-To: <373448.rc1913678383@nixpkgs.nixlore.dev>
References: <373448@nixpkgs.nixlore.dev> <373448.rc1913678383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373448#discussion_r1914367043
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rattler-build/package.nix b/pkgs/by-name/ra/rattler-build/package.nix
> @@ -1,51 +1,73 @@
> [...]
>  
> -  buildInputs = [
> -    openssl
> -  ];
> +  cargoBuildFlags = [ "--bin rattler-build" ]; # other bin like `generate-cli-docs` shouldn't be distributed.
>  
> -  doInstallCheck = true;
> +  postInstall = lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) (

I haven't dealt with shell completions much so maybe I'll ask someone else, any reference to the new docs?
