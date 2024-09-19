From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] ibus-engines.mozc-ut: init at 2.30.5544.102
Date: Thu, 19 Sep 2024 13:12:10 +0000
Message-ID: <314248.rc1766810229@nixpkgs.nixlore.dev>
In-Reply-To: <314248.rc1766708902@nixpkgs.nixlore.dev>
References: <314248@nixpkgs.nixlore.dev> <314248.rc1766708902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314248#discussion_r1766810229
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-mozc/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-mozc/default.nix
> @@ -1,52 +1,64 @@
> [...]
>  let
> -  zip-codes = fetchFromGitHub {
> -    owner = "musjj";
> -    repo = "jp-zip-codes";
> -    rev = "119c888a38032a92e139c52cd26f45bb495c4d54";
> -    hash = "sha256-uyAL2TcFJsYZACFDAxIQ4LE40Hi4PVrQRnJl5O5+RmU=";
> -  };
> +  ut-dictionary = merge-ut-dictionaries.override { inherit dictionaries; };

> Will this make the overriden merge-ut-dictionaries throw an error by default, 

No, It is only evaluated when any dictionary is in the list, on line 78.
I made it so you could build mozc with or without the dictionaries.
But I can see this being kind of confusing. I'm happy to change it.
