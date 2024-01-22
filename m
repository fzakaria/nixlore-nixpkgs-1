From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maltego: apply review comments from maltego init PR
Date: Mon, 22 Jan 2024 00:55:56 +0000
Message-ID: <278604.rc1461247072@nixpkgs.nixlore.dev>
In-Reply-To: <278604.rc1461241940@nixpkgs.nixlore.dev>
References: <278604@nixpkgs.nixlore.dev> <278604.rc1461241940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278604#discussion_r1461247072
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maltego/package.nix b/pkgs/by-name/ma/maltego/package.nix
> @@ -20,16 +20,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  desktopItems = [
>      (makeDesktopItem {
> -      name = finalAttrs.pname;
> +      name = "maltego";
>        desktopName = "Maltego";
> -      exec = finalAttrs.meta.mainProgram;
> -      icon = finalAttrs.pname;
> +      exec = "maltego";

No, rather about whether `exec` should be converted to use a string literal.

In contrast to the icon which could be named arbitrarily and does not depend on the package name, the `exec` should always be the same as `mainProgram` for as long as the package only has a single executable. It might make sense to keep this depending on `finalAttrs.meta.mainProgram`, but I don't really have any strong opinions about this.

On another note, it would be nice if we could pinpoint this stuff in the contributing docs, but I don't think that's a topic for this particular thread.
