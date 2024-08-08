From: "abread" <abread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python31{1,2}Packages.subliminal: 2.1.0 -> 2.2.1, python31{1,2}Packages.enzyme: 0.4.1 -> 0.5.2, python31{1,2}Packages.pysubs2: 1.6.1 -> 1.7.3
Date: Thu, 08 Aug 2024 07:52:05 +0000
Message-ID: <333098.rc1708873580@nixpkgs.nixlore.dev>
In-Reply-To: <333098.rc1708555643@nixpkgs.nixlore.dev>
References: <333098@nixpkgs.nixlore.dev> <333098.rc1708555643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333098#discussion_r1708873580
X-GitHub-Login: abread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ff/ffsubsync/package.nix b/pkgs/by-name/ff/ffsubsync/package.nix
> @@ -15,10 +16,12 @@ python3.pkgs.buildPythonApplication rec {
>      hash = "sha256-ZdKZeKfAUe/FXLOur9Btb5RgXewmy3EHunQphqlxpIc=";
>    };
>  
> -  nativeBuildInputs = with python3.pkgs; [
> -    setuptools
> +  patches = [
> +    ./python312.patch # currently not applied in any released version

Completely forgot it existed, it makes a whole lot more sense here, yes. Fixed.
