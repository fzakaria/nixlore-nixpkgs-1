From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dotnet: infrastructure updates
Date: Thu, 05 Dec 2024 20:10:46 +0000
Message-ID: <361563.rc1872010038@nixpkgs.nixlore.dev>
In-Reply-To: <361563.rc1870189599@nixpkgs.nixlore.dev>
References: <361563@nixpkgs.nixlore.dev> <361563.rc1870189599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361563#discussion_r1872010038
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fs/fsautocomplete/package.nix b/pkgs/by-name/fs/fsautocomplete/package.nix
> @@ -36,11 +36,10 @@ buildDotnetModule (finalAttrs: rec {
> [...]
> -      sdk_6_0
> -      sdk_7_0
> -      sdk_8_0
> -    ];
> +    sdk_8_0
> +    // {
> +      inherit (sdk_6_0) packages targetPackages;
> +    };

I'm just having a go at this, by applying `knownVulnerabilities` to the packages as well:

```
$ nix eval -f. fsautocomplete
«error: Package ‘Microsoft.AspNetCore.App.Ref-6.0.36’ in /home/david/src/nixpkgs/pkgs/build-support/dotnet/fetch-nupkg/default.nix:23 is marked as insecure, refusing to evaluate.


Known issues:
 - Dotnet SDK 6.0.428 is EOL, please use 8.0 (LTS) or 9.0 (Current)

You can install it anyway by allowing this package, using the
following methods:

a) To temporarily allow all insecure packages, you can use an environment
   variable for a single invocation of the nix tools:

     $ export NIXPKGS_ALLOW_INSECURE=1

   Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
         then pass `--impure` in order to allow use of environment variables.

b) for `nixos-rebuild` you can add ‘Microsoft.AspNetCore.App.Ref-6.0.36’ to
   `nixpkgs.config.permittedInsecurePackages` in the configuration.nix,
   like so:

     {
       nixpkgs.config.permittedInsecurePackages = [
         "Microsoft.AspNetCore.App.Ref-6.0.36"
       ];
     }

c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
   ‘Microsoft.AspNetCore.App.Ref-6.0.36’ to `permittedInsecurePackages` in
   ~/.config/nixpkgs/config.nix, like so:

     {
       permittedInsecurePackages = [
         "Microsoft.AspNetCore.App.Ref-6.0.36"
       ];
     }
```

It's going to be really painful for anyone who wants to use `permittedInsecurePackages`.
