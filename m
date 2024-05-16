From: "thenhnn" <thenhnn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/formats: add generator for PHP config files
Date: Thu, 16 May 2024 09:51:05 +0000
Message-ID: <311299.rc1603021410@nixpkgs.nixlore.dev>
In-Reply-To: <311299.rc1602980464@nixpkgs.nixlore.dev>
References: <311299@nixpkgs.nixlore.dev> <311299.rc1602980464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311299#discussion_r1603021410
X-GitHub-Login: thenhnn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats/php/default.nix b/pkgs/pkgs-lib/formats/php/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +      mkMixedArray = list: assert list != []; set: {_phpType = "mixed_array"; value = { inherit list set;}; };
> +      mkRaw = raw: {_phpType = "raw"; value = raw;};
> +    };
> +
> +    generate = name: value: pkgs.writeTextFile {
> +      inherit name;
> +      text = let
> +        phpHeader = "<?php\ndeclare(strict_types=1);\n";

@drupol said that's it's PHP best practice to do that, so you will not have problems with types when calling functions using `mkRaw`. I will add the comment explaining that.
