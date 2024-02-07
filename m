From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] putty: add desktop item
Date: Wed, 07 Feb 2024 19:09:47 +0000
Message-ID: <287037.rc1481958275@nixpkgs.nixlore.dev>
In-Reply-To: <287037.patch.73145ca8948a@nixpkgs.nixlore.dev>
References: <287037@nixpkgs.nixlore.dev> <287037.patch.73145ca8948a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287037#discussion_r1481958275
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/putty/default.nix b/pkgs/applications/networking/remote/putty/default.nix
> @@ -14,12 +14,31 @@ stdenv.mkDerivation rec {
> [...]
>    buildInputs = lib.optionals stdenv.hostPlatform.isUnix [
>      gtk3 ncurses
>    ] ++ lib.optional stdenv.isDarwin darwin.apple_sdk.libs.utmp;
>    enableParallelBuilding = true;
>  
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = "PuTTY SSH Cleit";

Typo?
```suggestion
      name = "PuTTY SSH Client";
```
