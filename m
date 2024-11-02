From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] slade, sladeUnstable: Fix and update
Date: Sat, 02 Nov 2024 18:23:42 +0000
Message-ID: <322061.rc1826640741@nixpkgs.nixlore.dev>
In-Reply-To: <322061.patch.8d96cec26104@nixpkgs.nixlore.dev>
References: <322061@nixpkgs.nixlore.dev> <322061.patch.8d96cec26104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322061#discussion_r1826640741
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wxwidgets/wxGTK32.nix b/pkgs/development/libraries/wxwidgets/wxGTK32.nix
> @@ -102,13 +104,17 @@ stdenv.mkDerivation rec {
> [...]
>      (if compat30 then "--enable-compat30" else "--disable-compat30")
>    ] ++ lib.optional unicode "--enable-unicode"
>    ++ lib.optional withMesa "--with-opengl"
>    ++ lib.optionals stdenv.hostPlatform.isDarwin [
>      "--with-osx_cocoa"
>      "--with-libiconv"
> +    "--with-urlsession" # for wxWebRequest
> +  ] ++ lib.optionals (!stdenv.isDarwin) [

```suggestion
  ] ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
```
