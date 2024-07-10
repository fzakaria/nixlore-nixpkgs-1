From: "emilioziniades" <emilioziniades@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maelstrom-clj: init at 0.2.3
Date: Wed, 10 Jul 2024 19:41:18 +0000
Message-ID: <325642.rc1672843341@nixpkgs.nixlore.dev>
In-Reply-To: <325642.rc1672360122@nixpkgs.nixlore.dev>
References: <325642@nixpkgs.nixlore.dev> <325642.rc1672360122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325642#discussion_r1672843341
X-GitHub-Login: emilioziniades
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maelstrom-clj/package.nix b/pkgs/by-name/ma/maelstrom-clj/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +,
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "maelstrom";
> +  version = "0.2.3";
> +
> +  src = fetchurl {
> +    url = "https://github.com/jepsen-io/maelstrom/releases/download/v${version}/maelstrom.tar.bz2";

I've tried building this from source and struggled. 

It seems like clojure projects don't have good support in nixpkgs. 

There's a precedent in nixpkgs to download pre-build jar files for clojure projects, for example [clojure-lsp](https://github.com/NixOS/nixpkgs/blob/ba6e3dc802f4035a3346fc747c2436198ecfa9e9/pkgs/by-name/cl/clojure-lsp/package.nix#L8).
