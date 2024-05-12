From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] zap: changed to unix platform
Date: Sun, 12 May 2024 07:58:11 +0000
Message-ID: <310201.rc1597576155@nixpkgs.nixlore.dev>
In-Reply-To: <310201.patch.14e8a2449eda@nixpkgs.nixlore.dev>
References: <310201@nixpkgs.nixlore.dev> <310201.patch.14e8a2449eda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310201#discussion_r1597576155
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/zap/default.nix b/pkgs/tools/networking/zap/default.nix
> @@ -1,46 +1,79 @@
> [...]
> +let
>    pname = "zap";
>    version = "2.15.0";
> -  src = fetchurl {
> -    url = "https://github.com/zaproxy/zaproxy/releases/download/v${version}/ZAP_${version}_Linux.tar.gz";
> -    sha256 = "sha256-ZBDhlrqrRYqSBOKar7V0X8oAOipsA4byxuXAS2diH6c=";
> +  sources = {
> +    linux = fetchurl {

This is a bit confusing. Which architecture is this supposed to be? `x86_64`, or is it architecture-independent?
