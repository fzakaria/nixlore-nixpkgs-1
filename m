From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mediagoblin: init at 0.14.0, nixos/mediagoblin: init
Date: Wed, 23 Oct 2024 12:57:13 +0000
Message-ID: <350578.rc1812705167@nixpkgs.nixlore.dev>
In-Reply-To: <350578.rc1812555596@nixpkgs.nixlore.dev>
References: <350578@nixpkgs.nixlore.dev> <350578.rc1812555596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350578#discussion_r1812705167
X-GitHub-Login: SuperSandro2000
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

That's just me hacking things together over multiple days 😅 

and yeah, I forgot to run the uglifier.
