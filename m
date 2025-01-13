From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rattler-build: 0.33.1 -> 0.34.1
Date: Mon, 13 Jan 2025 19:03:26 +0000
Message-ID: <373448.rc1913678383@nixpkgs.nixlore.dev>
In-Reply-To: <373448.patch.857715074da0@nixpkgs.nixlore.dev>
References: <373448@nixpkgs.nixlore.dev> <373448.patch.857715074da0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373448#discussion_r1913678383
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

```nix
postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
    # using named fd
    installShellCompletion --cmd foobar \
      --bash <($out/bin/foobar --bash-completion) \
      --fish <($out/bin/foobar --fish-completion) \
      --zsh <($out/bin/foobar --zsh-completion)
  '';
  ```
  Won't this look like a cleaner way of installing shell completions, according to the [docs](https://github.com/NixOS/nixpkgs/blob/ec484e71c4a3926ca39cca88208f18f9105be3b5/doc/hooks/installShellFiles.section.md?plain=1#L102)
