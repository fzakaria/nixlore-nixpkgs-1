From: "chiroptical" <chiroptical@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang_27: init at 27-rc2
Date: Sat, 13 Apr 2024 01:02:10 +0000
Message-ID: <303750.rc1563476820@nixpkgs.nixlore.dev>
In-Reply-To: <303750.patch.92b656e0446a@nixpkgs.nixlore.dev>
References: <303750@nixpkgs.nixlore.dev> <303750.patch.92b656e0446a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303750#discussion_r1563476820
X-GitHub-Login: chiroptical
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
> @@ -114,8 +117,18 @@ stdenv.mkDerivation ({
> [...]
>  
> +  # For OTP 27+ we need ex_doc to build the documentation
> +  # When exdocSupport is enabled, patch ex_doc and setup necessary assets
>    preConfigure = ''
>      ./otp_build autoconf
> +  '' + optionalString exdocSupport ''
> +    mkdir -p $out/bin
> +    cp ${exdoc}/bin/.ex_doc-wrapped $out/bin/ex_doc

Step 1. get the raw ex_doc executable and place it in the current derivation's `$out/bin`
