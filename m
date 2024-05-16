From: "thenhnn" <thenhnn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/formats: add generator for PHP config files
Date: Thu, 16 May 2024 09:54:49 +0000
Message-ID: <311299.rc1603026282@nixpkgs.nixlore.dev>
In-Reply-To: <311299.rc1602967468@nixpkgs.nixlore.dev>
References: <311299@nixpkgs.nixlore.dev> <311299.rc1602967468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311299#discussion_r1603026282
X-GitHub-Login: thenhnn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats/php/default.nix b/pkgs/pkgs-lib/formats/php/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +        description = "PHP value";
> +      };
> +  in {
> +
> +    inherit type;
> +
> +    lib = {
> +      mkMixedArray = list: assert list != []; set: {_phpType = "mixed_array"; value = { inherit list set;}; };

It's kinda bad, because if there's no indexed elements - why not use just set?

I replaced implementation to handle this case, not just throwing an error.
