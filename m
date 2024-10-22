From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oil, oils-for-unix: 0.22.0 -> 0.23.0 and deprecate oil
Date: Tue, 22 Oct 2024 07:50:55 +0000
Message-ID: <350417.rc1810151025@nixpkgs.nixlore.dev>
In-Reply-To: <350417.patch.b8c539e68ff4@nixpkgs.nixlore.dev>
References: <350417@nixpkgs.nixlore.dev> <350417.patch.b8c539e68ff4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350417#discussion_r1810151025
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oi/oil/package.nix b/pkgs/by-name/oi/oil/package.nix
> @@ -5,13 +5,13 @@ let
>      name = "readline-all"; paths = [ readline readline.dev ];
>    };
>  in
> -stdenv.mkDerivation rec {
> +lib.trivial.warn "'oil' is deprecated in favor of the much faster C++ compiled binary 'oils-for-unix'. It will be removed soon. See also https://github.com/oils-for-unix/oils/wiki/Oils-Deployments" stdenv.mkDerivation rec {

This warning will show up in every `nix-env -q` and `nix search`, so we shouldn't have it as it becomes spam my if many packages do that. We can add this to `aliases.nix` if we actually remove it.
