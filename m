From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Sun, 07 Jul 2024 21:14:47 +0000
Message-ID: <272380.rc1667766206@nixpkgs.nixlore.dev>
In-Reply-To: <272380.rc1667760414@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.rc1667760414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1667766206
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/mitm-cache/fetch.nix b/pkgs/build-support/mitm-cache/fetch.nix
> @@ -0,0 +1,45 @@
> [...]
> +, ...
> +}
> +@ attrs:
> +
> +let
> +  data' = builtins.removeAttrs
> +    (if builtins.isPath data then lib.importJSON data else data)
> +    [ "!version" ];

because mitm-cache lockfiles are different from Gradle lockfiles, mitm-cache lockfiles don't have `!comment`
