From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mobilizon: 5.1.1 -> 5.1.2, restart service on failure
Date: Wed, 19 Feb 2025 20:33:57 +0000
Message-ID: <383362.rc1962336046@nixpkgs.nixlore.dev>
In-Reply-To: <383362.patch.f01af3a8b4ff@nixpkgs.nixlore.dev>
References: <383362@nixpkgs.nixlore.dev> <383362.patch.f01af3a8b4ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383362#discussion_r1962336046
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mobilizon/default.nix b/pkgs/servers/mobilizon/default.nix
> @@ -153,18 +153,20 @@ mixRelease rec {
> [...]
>    passthru = {
> -    tests.smoke-test = nixosTests.mobilizon;
> +    tests = { inherit (nixosTests) mobilizon; };
>      updateScript = writeShellScriptBin "update.sh" ''
>        set -eou pipefail
>  
>        ${mix2nix}/bin/mix2nix '${src}/mix.lock' > pkgs/servers/mobilizon/mix.nix
> +      ${nixfmt-rfc-style}/bin/nixfmt pkgs/servers/mobilizon/mix.nix

```suggestion
      ${lib.getExe mix2nix} '${src}/mix.lock' > pkgs/servers/mobilizon/mix.nix
      ${lib.getExe nixfmt-rfc-style} pkgs/servers/mobilizon/mix.nix
```
