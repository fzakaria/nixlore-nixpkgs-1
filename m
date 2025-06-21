From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos: Add meta.tests
Date: Sat, 21 Jun 2025 17:17:05 +0000
Message-ID: <413892.rc2160089440@nixpkgs.nixlore.dev>
In-Reply-To: <413892.patch.a3c1ac6af039@nixpkgs.nixlore.dev>
References: <413892@nixpkgs.nixlore.dev> <413892.patch.a3c1ac6af039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413892#discussion_r2160089440
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/meta.nix b/nixos/modules/misc/meta.nix
> @@ -39,6 +39,73 @@ let
>      #   { file = "module location"; value = <path/to/doc.xml>; }
>      merge = loc: defs: defs;
>    };
> +
> +  # TODO: add to lib?
> +  resolveDefaultNix = p: if lib.pathType p == "directory" then p + "/default.nix" else p;

To potentially help the decision on the TODO: This is done elsewhere, too:

https://github.com/NixOS/nixpkgs/blob/2147c833c8c27e89510971fe9c1ec1f921810015/lib/customisation.nix#L294
