From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] ibus-engines.mozc-ut: init at 2.30.5544.102
Date: Thu, 19 Sep 2024 12:02:54 +0000
Message-ID: <314248.rc1766708902@nixpkgs.nixlore.dev>
In-Reply-To: <314248.patch.5566c5f66615@nixpkgs.nixlore.dev>
References: <314248@nixpkgs.nixlore.dev> <314248.patch.5566c5f66615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314248#discussion_r1766708902
X-GitHub-Login: h7x4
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

Will this make the overriden `merge-ut-dictionaries` throw an error by default, considering the `dictionaries ? [ ]` and the non-empty assertion in `merge-ut-dictionaries`? Maybe it would be better to do something along the lines of this instead?

```suggestion
  ut-dictionary = merge-ut-dictionaries.override (lib.optionalAttrs (dictionaries != [ ]) { inherit dictionaries; });
```
