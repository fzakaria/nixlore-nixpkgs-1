From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Improve `pkgs/by-name` code, minor fix
Date: Thu, 08 Feb 2024 00:15:47 +0000
Message-ID: <287083.rc1482262702@nixpkgs.nixlore.dev>
In-Reply-To: <287083.patch.89a7afabf8f4@nixpkgs.nixlore.dev>
References: <287083@nixpkgs.nixlore.dev> <287083.patch.89a7afabf8f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287083#discussion_r1482262702
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/eval.nix b/pkgs/test/nixpkgs-check-by-name/src/eval.nix
> @@ -62,37 +57,42 @@ let
> [...]
> +  # Information on all attributes that are in pkgs/by-name.
>    byNameAttrs = builtins.listToAttrs (map (name: {
>      inherit name;
>      value.ByName =
>        if ! pkgs ? ${name} then
>          { Missing = null; }
>        else
> +        # Evaluation failures are not allowed, so don' try to catch them

`don'` => `don't`.
