From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] proton-ge-custom: init at 9-1
Date: Wed, 13 Mar 2024 17:13:00 +0000
Message-ID: <294532.rc1523641029@nixpkgs.nixlore.dev>
In-Reply-To: <294532.rc1523100306@nixpkgs.nixlore.dev>
References: <294532@nixpkgs.nixlore.dev> <294532.rc1523100306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294532#discussion_r1523641029
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-ge-custom/package.nix b/pkgs/by-name/pr/proton-ge-custom/package.nix
> @@ -0,0 +1,41 @@
> +{ lib
> +, stdenvNoCC
> +, fetchurl
> +, writeScript
> +}:
> +stdenvNoCC.mkDerivation (finalAttrs: {

Ah, one downside of runCommand is that it doesn't really support `pname + version`; you must give it `name`.

In that case, `stdenvNoCC.mkDerivation` with a custom buildPhase actually sounds like a pretty sensible option; especially the NoCC part as it disable stripping etc.
