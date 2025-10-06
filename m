From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vintagestory: modernize
Date: Mon, 06 Oct 2025 12:49:52 +0000
Message-ID: <420002.rc2406085127@nixpkgs.nixlore.dev>
In-Reply-To: <420002.patch.cdfe9595794d@nixpkgs.nixlore.dev>
References: <420002@nixpkgs.nixlore.dev> <420002.patch.cdfe9595794d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420002#discussion_r2406085127
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vintagestory/package.nix b/pkgs/by-name/vi/vintagestory/package.nix
> @@ -6,25 +6,20 @@
> [...]
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "vintagestory";
>    version = "1.21.1";
>  
>    src = fetchurl {
> -    url = "https://cdn.vintagestory.at/gamefiles/stable/vs_client_linux-x64_${version}.tar.gz";
> +    url = "https://cdn.vintagestory.at/gamefiles/stable/vs_client_linux-x64_${finalAttrs.version}.tar.gz";

```suggestion
    url = "https://cdn.vintagestory.at/gamefiles/stable/vs_client_linux-x64_${version}.tar.gz";
```

Should not be changed https://github.com/NixOS/nixpkgs/issues/310373
