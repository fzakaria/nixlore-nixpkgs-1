From: "imadnyc" <imadnyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoho-mail: init
Date: Wed, 06 Mar 2024 14:58:23 +0000
Message-ID: <291451.rc1514632248@nixpkgs.nixlore.dev>
In-Reply-To: <291451.rc1511302781@nixpkgs.nixlore.dev>
References: <291451@nixpkgs.nixlore.dev> <291451.rc1511302781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291451#discussion_r1514632248
X-GitHub-Login: imadnyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zoho-mail/package.nix b/pkgs/by-name/zo/zoho-mail/package.nix
> @@ -0,0 +1,22 @@
> [...]
> +, appimageTools
> +, fetchurl
> +
> +}:
> +appimageTools.wrapType2  rec  {
> +  pname = "zoho-mail";
> +  version = "1.6.1";
> +

According to the [manual](https://nixos.org/manual/nixpkgs/stable/#sec-pkgs-appimageTools), it's to pass in runtime dependencies needed for FHS. You don't need to pass in dependencies already bundled in the appimage, but for stuff that it assumes is already on the system. What dependencies did you add to extrapkgs for this to work? I might have missed something. Also, I added the appimage as a fallback - I want to focus on packaging the deb.
