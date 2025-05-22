From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssh: fix Darwin and musl tests
Date: Thu, 22 May 2025 19:00:49 +0000
Message-ID: <409705.rc2103223679@nixpkgs.nixlore.dev>
In-Reply-To: <409705.patch.48959f25a4c8@nixpkgs.nixlore.dev>
References: <409705@nixpkgs.nixlore.dev> <409705.patch.48959f25a4c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409705#discussion_r2103223679
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
> @@ -134,69 +134,75 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  nativeCheckInputs =
> +    [
> +      openssl
> +    ]
> +    ++ lib.optional (!stdenv.hostPlatform.isDarwin) hostname
> +    ++ lib.optional (!stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isMusl) softhsm;
> +  preCheck =
> +    lib.optionalString (stdenv.hostPlatform == stdenv.buildPlatform) ''

I see `stdenv.hostPlatform == stdenv.buildPlatform` a lot of other places, so even though it doesn't look like exactly the right check, ✅.

I also see `stdenv.buildPlatform.canExecute stdenv.hostPlatform` which looks better.
