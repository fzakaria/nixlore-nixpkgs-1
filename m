From: "imadnyc" <imadnyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp-terminal: added initial linux support
Date: Fri, 23 Feb 2024 01:05:40 +0000
Message-ID: <290731.rc1500123094@nixpkgs.nixlore.dev>
In-Reply-To: <290731.rc1500119941@nixpkgs.nixlore.dev>
References: <290731@nixpkgs.nixlore.dev> <290731.rc1500119941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290731#discussion_r1500123094
X-GitHub-Login: imadnyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/warp-terminal/package.nix b/pkgs/by-name/wa/warp-terminal/package.nix
> @@ -2,11 +2,24 @@
> [...]
> +let
> +pname = "warp-terminal";
> +version = "0.2023.12.05.08.02.stable_00";
> +
> +linux = appimageTools.wrapType2 {
> +  inherit pname version;
> +  src = fetchurl {
> +    url = "https://app.warp.dev/download?package=appimage";

Oh, thanks! How did you find this by the way?
