From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeshow: init at 1.2.1
Date: Wed, 07 Aug 2024 10:11:07 +0000
Message-ID: <332658.rc1706748031@nixpkgs.nixlore.dev>
In-Reply-To: <332658.rc1705290919@nixpkgs.nixlore.dev>
References: <332658@nixpkgs.nixlore.dev> <332658.rc1705290919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332658#discussion_r1706748031
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freeshow/package.nix b/pkgs/by-name/fr/freeshow/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +          hash = "sha256-RBI8IkxY6Xd36vCVDJy9sqpEisB/48hwQo+mg5XTCOs=";
> +        };
> +      }
> +      .${stdenv.system} or (throw "Unsupported system: ${stdenv.system}");
> +
> +  appimageContents = appimageTools.extract { inherit pname version src; };
> +
> +  meta = {

There's nothing in the manual nor that I saw in the contributing guidelines that enforces an ordering for `meta`, nor does CI enforce such an ordering. And merge conflicts should only really matter for treewides, not individual package changes.

Since there's no evidence to support an ordering, nor a strong implied consensus either, I would consider that an individual's opinion, not something we enforce in nixpkgs.
