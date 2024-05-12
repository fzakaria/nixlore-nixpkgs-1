From: "augustomelo" <augustomelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] zap: changed to unix platform
Date: Sun, 12 May 2024 17:15:34 +0000
Message-ID: <310201.rc1597678211@nixpkgs.nixlore.dev>
In-Reply-To: <310201.rc1597576155@nixpkgs.nixlore.dev>
References: <310201@nixpkgs.nixlore.dev> <310201.rc1597576155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310201#discussion_r1597678211
X-GitHub-Login: augustomelo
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

for Linux they [don't mention ](https://www.zaproxy.org/download/) so I think it should be `x86_64`, the available ones are:

- Windows (64) Installer
- Windows (32) Installer
- Linux Installer
- Linux Package
- macOS (Intel - amd64) Installer
- macOS (Apple Silicon - aarch64) Installer
- Cross Platform Package
- Core Cross Platform Package
