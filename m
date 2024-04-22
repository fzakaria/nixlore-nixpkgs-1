From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.trivial: rename NIX_ABORT_ON_WARN to NIXPKGS_ABORT_ON_WARN
Date: Mon, 22 Apr 2024 17:41:00 +0000
Message-ID: <306026.rc1575143646@nixpkgs.nixlore.dev>
In-Reply-To: <306026.patch.7edb2fc1d90c@nixpkgs.nixlore.dev>
References: <306026@nixpkgs.nixlore.dev> <306026.patch.7edb2fc1d90c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306026#discussion_r1575143646
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -698,8 +711,9 @@ in {
>      ```
>    */
>    warn =
> -    if lib.elem (builtins.getEnv "NIX_ABORT_ON_WARN") ["1" "true" "yes"]
> -    then msg: builtins.trace "[1;31mwarning: ${msg}[0m" (abort "NIX_ABORT_ON_WARN=true; warnings are treated as unrecoverable errors.")
> +    if lib.elem (builtins.getEnv "NIXPKGS_ABORT_ON_WARN") [ "1" "true" "yes" ]
> +    || lib.elem (builtins.getEnv "NIX_ABORT_ON_WARN") [ "1" "true" "yes" ]

Let's have a comment here to mention that this one is deprecated, referring to `printDeprecationWarning`
