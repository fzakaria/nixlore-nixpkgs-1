From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssh: fix Darwin and musl tests
Date: Thu, 22 May 2025 18:57:55 +0000
Message-ID: <409705.rc2103219638@nixpkgs.nixlore.dev>
In-Reply-To: <409705.patch.48959f25a4c8@nixpkgs.nixlore.dev>
References: <409705@nixpkgs.nixlore.dev> <409705.patch.48959f25a4c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409705#discussion_r2103219638
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
> @@ -134,69 +134,75 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  '';
> +  nativeCheckInputs =
> +    [
> +      openssl
> +    ]
> +    ++ lib.optional (!stdenv.hostPlatform.isDarwin) hostname
> +    ++ lib.optional (!stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isMusl) softhsm;
> +  preCheck =

Suggest a little more room to breathe here.

```suggestion

  preCheck =
```
