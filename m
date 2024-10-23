From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mediagoblin: init at 0.14.0, nixos/mediagoblin: init
Date: Wed, 23 Oct 2024 11:42:36 +0000
Message-ID: <350578.rc1812555596@nixpkgs.nixlore.dev>
In-Reply-To: <350578.patch.ff9dd57d3dda@nixpkgs.nixlore.dev>
References: <350578@nixpkgs.nixlore.dev> <350578.patch.ff9dd57d3dda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350578#discussion_r1812555596
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mediagoblin.nix b/nixos/modules/services/web-apps/mediagoblin.nix
> @@ -0,0 +1,322 @@
> [...]
> +    inherit (lib.strings) replicate;
> +  in (replicate depth "[") + k + (replicate depth "]") + "\n" + lib.generators.toINIWithGlobalSection {
> +      mkKeyValue = mkSubSectionKeyValue (depth+1);
> +    } { globalSection = v; }
> +  else
> +    lib.generators.mkKeyValueDefault {
> +      mkValueString = v: if lib.isString v then ''"${v}"''
> +      else lib.generators.mkValueStringDefault { } v;

if/then/else on different lines but also with different indentation levels is hardly readable. Is this owed to nixfmt-rfc-style?
