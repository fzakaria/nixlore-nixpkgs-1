From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bundlerEnv: Fix passthru not being passed-through
Date: Mon, 17 Jun 2024 15:29:04 +0000
Message-ID: <317076.rc1643002919@nixpkgs.nixlore.dev>
In-Reply-To: <317076.rc1642933912@nixpkgs.nixlore.dev>
References: <317076@nixpkgs.nixlore.dev> <317076.rc1642933912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317076#discussion_r1643002919
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/bundled-common/default.nix b/pkgs/development/ruby-modules/bundled-common/default.nix
> @@ -182,7 +183,7 @@ let
>              exit 1
>            '';
>          };
> -    });
> +    } // passthru);

This is appended to the assignment to `passthru`; `passthru = (lib.optionalAttrs … { … } // rec { … } // passthru);`.
