From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos: Add meta.tests
Date: Sat, 21 Jun 2025 18:59:58 +0000
Message-ID: <413892.rc2160118960@nixpkgs.nixlore.dev>
In-Reply-To: <413892.rc2160089440@nixpkgs.nixlore.dev>
References: <413892@nixpkgs.nixlore.dev> <413892.rc2160089440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413892#discussion_r2160118960
X-GitHub-Login: roberth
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

I'd removed the TODO while fixing my definition, but actually that made them equivalent, so yes. This should be done, and it should be done in a separate PR.
