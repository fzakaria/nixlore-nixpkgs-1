From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: fix and improve some `src`s
Date: Sat, 05 Apr 2025 21:32:33 +0000
Message-ID: <391262.rc2029975082@nixpkgs.nixlore.dev>
In-Reply-To: <391262.patch.4c9993c5a4ad@nixpkgs.nixlore.dev>
References: <391262@nixpkgs.nixlore.dev> <391262.patch.4c9993c5a4ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391262#discussion_r2029975082
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xm/xmlsec/package.nix b/pkgs/by-name/xm/xmlsec/package.nix
> @@ -21,8 +21,13 @@ lib.fix (
>      version = "1.3.7";
>  
>      src = fetchurl {
> -      url = "https://www.aleksey.com/xmlsec/download/xmlsec1-${version}.tar.gz";
> -      sha256 = "sha256-2C6TtpuKogWmFrYpF6JpMiv2Oj6q+zd1AU5hdSsgE+o=";
> +      urls = [

Tested with `nix-build -A xmlsec.src --check` ✅
