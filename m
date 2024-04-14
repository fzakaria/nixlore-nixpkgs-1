From: "chiroptical" <chiroptical@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang_27: init at 27-rc2
Date: Sun, 14 Apr 2024 01:29:14 +0000
Message-ID: <303750.rc1564369344@nixpkgs.nixlore.dev>
In-Reply-To: <303750.patch.92b656e0446a@nixpkgs.nixlore.dev>
References: <303750@nixpkgs.nixlore.dev> <303750.patch.92b656e0446a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303750#discussion_r1564369344
X-GitHub-Login: chiroptical
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
> @@ -114,8 +117,21 @@ stdenv.mkDerivation ({
>      ${postPatch}
>    '';
>  
> +  # For OTP 27+ we need ex_doc to build the documentation
> +  # When exdocSupport is enabled, grab the raw ex_doc executable from the exdoc
> +  # derivation. Next, patch the first line to use the escript that will be
> +  # built during the build phase of this derivation. Finally, building the
> +  # documentation requires the erlang-logo.png asset.

@happysalada documented 😃
