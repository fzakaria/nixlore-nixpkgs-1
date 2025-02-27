From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] simplenote: init at version 2.22.2
Date: Thu, 27 Feb 2025 08:40:35 +0000
Message-ID: <373955.rc1973125109@nixpkgs.nixlore.dev>
In-Reply-To: <373955.rc1963044728@nixpkgs.nixlore.dev>
References: <373955@nixpkgs.nixlore.dev> <373955.rc1963044728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373955#discussion_r1973125109
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simplenote/package.nix b/pkgs/by-name/si/simplenote/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +      icon = "simplenote";
> +      description = "The simplest way to keep notes";
> +    }
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {

Just remove it here and inside the attrset use fully qualified names such as `with lib.maintainers; [...], lib.licenses....` etc. `with lib;` is problematic due to increased evaluation time, and is less readable when used over an attrset. It is a good practice to not use `with lib;` in nixpkgs, overall.
