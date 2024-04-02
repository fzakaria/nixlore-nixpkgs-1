From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kshutdown: init at 5.91-beta
Date: Tue, 02 Apr 2024 13:06:15 +0000
Message-ID: <298729.rc1547846083@nixpkgs.nixlore.dev>
In-Reply-To: <298729.rc1547606034@nixpkgs.nixlore.dev>
References: <298729@nixpkgs.nixlore.dev> <298729.rc1547606034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298729#discussion_r1547846083
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ks/kshutdown/package.nix b/pkgs/by-name/ks/kshutdown/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +stdenv.mkDerivation (finalAttrs:  {
> +  pname = "kshutdown";
> +  version = "5.91-beta";
> +
> +  src = fetchurl {
> +    #url = "https://sf.net/projects/kshutdown/files/KShutdown/${finalAttrs.version}/kshutdown-source-${finalAttrs.version}.zip/download";
> +    url = "https://downloads.sourceforge.net/project/kshutdown/KShutdown/${finalAttrs.version}/kshutdown-source-${finalAttrs.version}.zip";

The full url you are using is correct, but we have support for using mirrors that avoids hardcoding the url for various providers:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchurl/mirrors.nix
