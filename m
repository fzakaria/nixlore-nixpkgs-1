From: "stuebinm" <stuebinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.trivial: rename NIX_ABORT_ON_WARN to NIXPKGS_ABORT_ON_WARN
Date: Mon, 22 Apr 2024 21:25:50 +0000
Message-ID: <306026.rc1575375698@nixpkgs.nixlore.dev>
In-Reply-To: <306026.rc1575142368@nixpkgs.nixlore.dev>
References: <306026@nixpkgs.nixlore.dev> <306026.rc1575142368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306026#discussion_r1575375698
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -12,7 +12,20 @@ let
> [...]
> +
> +  # We have to use builtins here in place of lib.warn, as otherwise its
> +  # definition would depend on itself. Further, we do not want this to
> +  # actually abort even if NIX_ABORT_ON_WARN is set, as otherwise legacy
> +  # uses of this variable would immediately result in an unrecoverable
> +  # error where there should be a deprecation warning.
> +  printDeprecationWarning =
> +    if builtins.getEnv "NIX_ABORT_ON_WARN" != "" then

I have done so, though aesthetically I don't particularly like the result. If you can think of any nicer way to do this, please let me know / feel free to edit this branch.
