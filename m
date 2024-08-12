From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] treewide: modernize python packages
Date: Mon, 12 Aug 2024 13:48:06 +0000
Message-ID: <334030.rc1713817941@nixpkgs.nixlore.dev>
In-Reply-To: <334030.patch.3acdcfb661d5@nixpkgs.nixlore.dev>
References: <334030@nixpkgs.nixlore.dev> <334030.patch.3acdcfb661d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334030#discussion_r1713817941
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/boiboite-opener-framework/default.nix b/pkgs/development/python-modules/boiboite-opener-framework/default.nix
> @@ -25,7 +25,7 @@ buildPythonPackage rec {
>  
>    postPatch = ''
>      substituteInPlace setup.py \
> -      --replace "scapy==2.5.0rc1" "scapy"
> +      --replace-fail "scapy==2.5.0rc1" "scapy"
>    '';

```suggestion
  pythonRelaxDeps = [ "scapy" ];
```
