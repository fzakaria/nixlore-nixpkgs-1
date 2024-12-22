From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rabbitmq-server: Fix reported version
Date: Sun, 22 Dec 2024 17:58:12 +0000
Message-ID: <367395.rc1895010289@nixpkgs.nixlore.dev>
In-Reply-To: <367395.patch.9519eee82124@nixpkgs.nixlore.dev>
References: <367395@nixpkgs.nixlore.dev> <367395.patch.9519eee82124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367395#discussion_r1895010289
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rabbitmq-server/package.nix b/pkgs/by-name/ra/rabbitmq-server/package.nix
> @@ -106,6 +107,19 @@ stdenv.mkDerivation rec {
>      rm $out/INSTALL
>    '';
>  
> +  # Can not use versionCheckHook since that doesn't allow for setting environment variables
> +  # which is necessary since Erlang needs a $HOME for the Cookie.

`testers.testVersion` can be used with custom env variables. Something along the lines of: https://github.com/NixOS/nixpkgs/blob/b10e42649fd8fd7aff02e83c7853c80eefe92644/pkgs/by-name/fe/feather/package.nix#L75-L80
