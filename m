From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/formats: add generator for PHP config files
Date: Thu, 16 May 2024 09:38:01 +0000
Message-ID: <311299.rc1602997004@nixpkgs.nixlore.dev>
In-Reply-To: <311299.rc1602972823@nixpkgs.nixlore.dev>
References: <311299@nixpkgs.nixlore.dev> <311299.rc1602972823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311299#discussion_r1602997004
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats/php/default.nix b/pkgs/pkgs-lib/formats/php/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +      (lib.concatStringsSep ", ")
> +    ];
> +    attrs = set:
> +      if set ? _phpType then specialType set
> +      else
> +          "[" + attrsContent set + "]";
> +
> +    mixedArray = {list, set}: "[${listContent list}, ${attrsContent set}]";

(fwiw PHP supports trailing commas in lists. In fact, I know of coding styles that mandate those ;)
