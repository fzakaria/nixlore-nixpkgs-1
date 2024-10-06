From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starpls-bin: Fix dynamically linked dependencies
Date: Sun, 06 Oct 2024 00:38:34 +0000
Message-ID: <345315.rc1788778198@nixpkgs.nixlore.dev>
In-Reply-To: <345315.patch.734b7fff35bc@nixpkgs.nixlore.dev>
References: <345315@nixpkgs.nixlore.dev> <345315.patch.734b7fff35bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345315#discussion_r1788778198
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/starpls-bin/package.nix b/pkgs/by-name/st/starpls-bin/package.nix
> @@ -19,6 +19,14 @@ stdenv.mkDerivation (finalAttrs: {
>    dontConfigure = true;
>    dontBuild = true;
>  
> +  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
> +    autoPatchelfHook
> +  ];
> +
> +  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [

```suggestion
  buildInputs = lib.optionals stdenv.hostPlatform.isElf [
```
