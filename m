From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/simplesamlphp: init
Date: Wed, 24 Apr 2024 19:03:39 +0000
Message-ID: <305981.rc1578379483@nixpkgs.nixlore.dev>
In-Reply-To: <305981.r2020661705@nixpkgs.nixlore.dev>
References: <305981@nixpkgs.nixlore.dev> <305981.r2020661705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305981#discussion_r1578379483
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -274,6 +274,85 @@ rec {
> [...]
> +
> +    inherit type;
> +    lib = phpLib;
> +
> +    generate = name: value: pkgs.writeTextFile {
> +      name = "config.php";
> +      text = phpLib.phpFile "${finalVariable} = ${phpLib.buildPhpExpression value };";
> +    };

Taking a step back, can't we just encode to a JSON file and generate some static PHP to decode that? I don't write PHP, but something like
```nix
text = ''
  <?php 
  $json_data = json_decode(file_get_contents('${json.generate "${name}-json" value}'),true); 
  ?>
''
```
This way we can also reuse `pkgs.format.json`'s `type` and semantics.
