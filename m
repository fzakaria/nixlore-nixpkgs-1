From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/formats: add generator for PHP config files
Date: Tue, 14 May 2024 06:42:45 +0000
Message-ID: <311299.rc1599461736@nixpkgs.nixlore.dev>
In-Reply-To: <311299.patch.083f211783ca@nixpkgs.nixlore.dev>
References: <311299@nixpkgs.nixlore.dev> <311299.patch.083f211783ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311299#discussion_r1599461736
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -274,6 +274,68 @@ rec {
> [...]
> +    lib = {
> +      mkMixedArray = list: assert list != []; set: {_phpType = "mixed_array"; value = { inherit list set;}; };
> +      mkRaw = raw: {_phpType = "raw"; value = raw;};
> +    };
> +
> +    generate = name: value: pkgs.writeTextFile {
> +      name = "config.php";
> +      text = if finalVariable == null then "<?php\nreturn ${toPHP value};\n" else "<?php\n${finalVariable} = ${toPHP value};\n";

Could we add `declare(strict_types=1);` ?
