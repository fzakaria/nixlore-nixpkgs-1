From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treedome: 0.5.1 -> 0.5.4
Date: Sun, 01 Dec 2024 03:48:14 +0000
Message-ID: <360651.rc1864722617@nixpkgs.nixlore.dev>
In-Reply-To: <360651.patch.d0c07d78d12b@nixpkgs.nixlore.dev>
References: <360651@nixpkgs.nixlore.dev> <360651.patch.d0c07d78d12b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360651#discussion_r1864722617
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/treedome/package.nix b/pkgs/by-name/tr/treedome/package.nix
> @@ -80,47 +75,33 @@ rustPlatform.buildRustPackage {
> [...]
> -
> -    cp target/release/bundle/deb/treedome_0.0.0_amd64/data/usr/bin/treedome $out/bin/treedome
> -    cp -R target/release/bundle/deb/treedome_0.0.0_amd64/data/usr/share/** $out/share/
> -
> -    runHook postInstall
> -  '';
> +  env = {
> +    VERGEN_GIT_DESCRIBE=version;

```suggestion
    VERGEN_GIT_DESCRIBE = version;
```
