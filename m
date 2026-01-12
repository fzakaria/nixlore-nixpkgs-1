From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vintagestory: modernize
Date: Mon, 12 Jan 2026 06:34:42 +0000
Message-ID: <420002.rc2681020118@nixpkgs.nixlore.dev>
In-Reply-To: <420002.patch.cdfe9595794d@nixpkgs.nixlore.dev>
References: <420002@nixpkgs.nixlore.dev> <420002.patch.cdfe9595794d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420002#discussion_r2681020118
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vintagestory/package.nix b/pkgs/by-name/vi/vintagestory/package.nix
> @@ -93,39 +86,48 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  ++ lib.optionals waylandSupport [
> +    "--set-default"
> +    "OPENTK_4_USE_WAYLAND"
> +    "1"
> +  ];
> +
> +  preFixup = ''
> +     makeWrapperArgs+=(--prefix LD_LIBRARY_PATH : "$(IFS=:; echo ''${runtimeLibs[@]})")

```suggestion
     makeWrapperArgs+=(--prefix LD_LIBRARY_PATH : "$(concatStringsSep : runtimeLibs)
```
