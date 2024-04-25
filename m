From: "thenhnn" <thenhnn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/simplesamlphp: init
Date: Thu, 25 Apr 2024 05:16:20 +0000
Message-ID: <305981.rc1578856495@nixpkgs.nixlore.dev>
In-Reply-To: <305981.rc1578379483@nixpkgs.nixlore.dev>
References: <305981@nixpkgs.nixlore.dev> <305981.rc1578379483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305981#discussion_r1578856495
X-GitHub-Login: thenhnn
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

There's no problem if it's only **assoctiative array** or **indexed array**. But PHP allows array to be both at the same time.

Currently it's looks like this:
```nix
default = {
   "" = [ "exampleauth:UserPass" ];
   "user:password" = {
       uid = [ "user" ];
       cn = [ "user" ];
       mail = [ "user@nixos.org" ];
   };
};
```
