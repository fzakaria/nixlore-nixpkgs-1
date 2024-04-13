From: "chiroptical" <chiroptical@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang_27: init at 27-rc2
Date: Sat, 13 Apr 2024 01:04:47 +0000
Message-ID: <303750.rc1563483069@nixpkgs.nixlore.dev>
In-Reply-To: <303750.patch.92b656e0446a@nixpkgs.nixlore.dev>
References: <303750@nixpkgs.nixlore.dev> <303750.patch.92b656e0446a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303750#discussion_r1563483069
X-GitHub-Login: chiroptical
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
> @@ -114,8 +117,18 @@ stdenv.mkDerivation ({
> [...]
> +  '' + optionalString exdocSupport ''
> +    mkdir -p $out/bin
> +    cp ${exdoc}/bin/.ex_doc-wrapped $out/bin/ex_doc
> +    sed -i "1 s:^.*$:#!$out/bin/escript:" $out/bin/ex_doc
> +    export EX_DOC=$out/bin/ex_doc
> +
> +    mkdir -p $out/lib/erlang/system/doc/assets
> +    cp $src/system/doc/assets/erlang-logo.png $out/lib/erlang/system/doc/assets

Without this asset, we can't build the documentation. I am unsure if this asset will move in the future so maybe this needs to be configurable for each version of OTP past 27.
