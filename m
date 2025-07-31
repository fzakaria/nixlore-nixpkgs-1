From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshwifty: init at 0.4.0-beta-release
Date: Thu, 31 Jul 2025 09:04:45 +0000
Message-ID: <419484.c3139135398@nixpkgs.nixlore.dev>
In-Reply-To: <419484@nixpkgs.nixlore.dev>
References: <419484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419484#issuecomment-3139135398
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ### Review 1
> 
>     * We can remove the use of `let` bindings entirely by just moving the `sshwifty-ui` drv into the main one.
> 
>     * `buildGoModule` has support for `finalAttrs` so lets use that.
> 
>     * The license is AGPL3+ not AGPL3 only. (from `LICENSE.md`)
> 
>     * Please do the integration tests on your end to make sure this didn't cause a regression anywhere.
> 
> 
> ```diff
> diff --git a/pkgs/by-name/ss/sshwifty/package.nix b/pkgs/by-name/ss/sshwifty/package.nix
> index 4bf22ea6bf57..67773bd184e6 100644
> --- a/pkgs/by-name/ss/sshwifty/package.nix
> +++ b/pkgs/by-name/ss/sshwifty/package.nix
> @@ -5,20 +5,20 @@
>    fetchFromGitHub,
>    go,
>  }:
> -
> -let
> +buildGoModule (finalAttrs: {
> +  pname = "sshwifty";
>    version = "0.3.25-beta-release";
> 
> +  src = fetchFromGitHub {
> +    owner = "nirui";
> +    repo = "sshwifty";
> +    tag = finalAttrs.version;
> +    hash = "sha256-gcr/l3fV7s1cwoTGrdMiT1JyxxQOGLrY1qHOBt9oy3w=";
> +  };
> +
>    sshwifty-ui = buildNpmPackage {
>      pname = "sshwifty-ui";
> -    inherit version;
> -
> -    src = fetchFromGitHub {
> -      owner = "nirui";
> -      repo = "sshwifty";
> -      tag = version;
> -      hash = "sha256-gcr/l3fV7s1cwoTGrdMiT1JyxxQOGLrY1qHOBt9oy3w=";
> -    };
> +    inherit (finalAttrs) version src;
> 
>      npmDepsHash = "sha256-Suo678zynlRqcsY5G0LL4hailRjyi7TWwO5Xs3ACKKI=";
> 
> @@ -31,17 +31,15 @@ let
> 
>      nativeBuildInputs = [ go ];
>    };
> -in
> -buildGoModule rec {
> -  pname = "sshwifty";
> -  inherit version;
> 
> -  src = sshwifty-ui + "/lib/node_modules/sshwifty-ui";
> +  postPatch = ''
> +     cp -r ${finalAttrs.sshwifty-ui}/lib/node_modules/sshwifty-ui/* .
> +  '';
> 
>    vendorHash = "sha256-tmbAsN0T1rXGvLWlx7c7AKnq4dquSPmfjaRxn3+ve+k=";
> 
>    ldflags = [
> -    "-s -w -X github.com/nirui/sshwifty/application.version=${version}"
> +    "-s -w -X github.com/nirui/sshwifty/application.version=${finalAttrs.version}"
>    ];
> 
>    postInstall = ''
> @@ -51,9 +49,9 @@ buildGoModule rec {
>    meta = {
>      description = "WebSSH & WebTelnet client";
>      homepage = "https://github.com/nirui/sshwifty";
> -    license = lib.licenses.agpl3Only;
> +    license = lib.licenses.agpl3Plus;
>      platforms = lib.platforms.linux;
>      maintainers = with lib.maintainers; [ ungeskriptet ];
>      mainProgram = "sshwifty";
>    };
> -}
> +})
> ```

Thanks, applied and tested
