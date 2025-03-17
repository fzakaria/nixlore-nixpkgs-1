From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpm_{8,9,10}: add updateScript; pnpm_10: 10.6.3 -> 10.6.5
Date: Mon, 17 Mar 2025 15:32:26 +0000
Message-ID: <390687.rc1999038058@nixpkgs.nixlore.dev>
In-Reply-To: <390687.patch.69151f761be3@nixpkgs.nixlore.dev>
References: <390687@nixpkgs.nixlore.dev> <390687.patch.69151f761be3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390687#discussion_r1999038058
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pnpm/generic.nix b/pkgs/development/tools/pnpm/generic.nix
> @@ -75,6 +79,28 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>        tests.version = lib.optionalAttrs withNode (
>          testers.testVersion { package = finalAttrs.finalPackage; }
>        );
> +      updateScript = writeScript "discord-update-script" ''
> +        #!/usr/bin/env nix-shell
> +        #!nix-shell -i bash -p curl jq common-updater-scripts

```suggestion
        #!nix-shell --pure -i bash --keep GITHUB_TOKEN -p cacert curl jq common-updater-scripts
```
