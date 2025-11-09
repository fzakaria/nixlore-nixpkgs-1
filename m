From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vintagestory: modernize
Date: Sun, 09 Nov 2025 07:48:36 +0000
Message-ID: <420002.rc2507675025@nixpkgs.nixlore.dev>
In-Reply-To: <420002.rc2406085127@nixpkgs.nixlore.dev>
References: <420002@nixpkgs.nixlore.dev> <420002.rc2406085127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420002#discussion_r2507675025
X-GitHub-Login: ShamrockLee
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

Such pitfall can be prevented by `versionCheckHook`.

```
  doInstallCheck = true;

  installCheckInputs = [ versionCheckHook ];
```

`versionCheckHook` automagically refer to `meta.mainProgram` via `"$NIX_MAIN_PROGRAM"`.
