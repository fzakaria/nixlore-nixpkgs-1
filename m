From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cc-wrapper: add support for `shadowstack` hardening flag
Date: Sun, 28 Jul 2024 16:22:47 +0000
Message-ID: <326819.rc1694277863@nixpkgs.nixlore.dev>
In-Reply-To: <326819.rc1694270970@nixpkgs.nixlore.dev>
References: <326819@nixpkgs.nixlore.dev> <326819.rc1694270970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326819#discussion_r1694277863
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -292,10 +292,20 @@ let
> [...]
> +            enableCET = if self'.stdenv.hostPlatform.isx86_64 then "permissive" else false;
> +            enableCETRuntimeDefault = enableCET != false;
> +          };
> +        } // lib.optionalAttrs (with super'.stdenv.hostPlatform; isx86_64 && isLinux) {
> +          # causes shadowstack disablement
> +          pcre = super'.pcre.override { enableJit = false; };
> +          pcre-cpp = super'.pcre-cpp.override { enableJit = false; };
> +          pcre16 = super'.pcre16.override { enableJit = false; };

Not sure if this answers the question, but here I think is the starting point that lead to this: https://github.com/NixOS/nixpkgs/pull/326819#issuecomment-2238442118 . TLDR: legacy PCRE JIT is broken with shadow stack, so either JIT or shadow stack have to be disabled, and the latter has cascade effects.
