From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lutgen: add shell completions
Date: Wed, 03 Jan 2024 04:18:07 +0000
Message-ID: <278390.rc1440054067@nixpkgs.nixlore.dev>
In-Reply-To: <278390.patch.fd4bd3729118@nixpkgs.nixlore.dev>
References: <278390@nixpkgs.nixlore.dev> <278390.patch.fd4bd3729118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278390#discussion_r1440054067
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lutgen/package.nix b/pkgs/by-name/lu/lutgen/package.nix
> @@ -16,10 +17,21 @@ rustPlatform.buildRustPackage rec {
>  
>    cargoHash = "sha256-DiorrgTH9lIdmaZL7451uCXj9X7M6eHf4MQc85MpU7s=";
>  
> +  nativeBuildInputs = [
> +    installShellFiles
> +  ];
> +
> +  postInstall = ''

```suggestion
  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
```
