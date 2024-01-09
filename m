From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [RFC 140 2a] `pkgs/by-name`: Enforce for new packages
Date: Tue, 09 Jan 2024 22:27:23 +0000
Message-ID: <275539.rc1446686252@nixpkgs.nixlore.dev>
In-Reply-To: <275539.patch.cbff02834f3c@nixpkgs.nixlore.dev>
References: <275539@nixpkgs.nixlore.dev> <275539.patch.cbff02834f3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275539#discussion_r1446686252
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/eval.nix b/pkgs/test/nixpkgs-check-by-name/src/eval.nix
> @@ -79,15 +79,34 @@ let
> [...]
> +          else
> +            { EvalFailure = null; };
> +      }
> +    ]
> +  ) (builtins.attrNames (builtins.removeAttrs pkgs attrs));
>  in
> -attrInfos
> +byNameAttrs ++ nonByNameAttrs

I don't think this is sorted anymore. Might not matter.
