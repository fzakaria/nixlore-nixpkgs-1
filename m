From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stub-ld: init module
Date: Sat, 25 Nov 2023 09:11:41 +0000
Message-ID: <269551.rc1404813340@nixpkgs.nixlore.dev>
In-Reply-To: <269551.patch.0863f6d2da0b@nixpkgs.nixlore.dev>
References: <269551@nixpkgs.nixlore.dev> <269551.patch.0863f6d2da0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269551#discussion_r1404813340
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/stub-ld.nix b/nixos/modules/config/stub-ld.nix
> @@ -0,0 +1,76 @@
> [...]
> +    description = mdDoc ''
> +      Install a stub ELF loader to print an informative error message
> +      in the event that a user attempts to run an ELF binary not
> +      compiled for NixOS.
> +    '';
> +  };
> +
> +  config = mkIf config.environment.stub-ld {

```suggestion
  config = mkIf config.environment.stub-ld.enable {
```
