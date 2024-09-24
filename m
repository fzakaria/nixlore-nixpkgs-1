From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] esp-idf: init at v5.3
Date: Tue, 24 Sep 2024 20:19:27 +0000
Message-ID: <336992.rc1774024357@nixpkgs.nixlore.dev>
In-Reply-To: <336992.patch.160b9a47b39a@nixpkgs.nixlore.dev>
References: <336992@nixpkgs.nixlore.dev> <336992.patch.160b9a47b39a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336992#discussion_r1774024357
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/es/esp-idf/esp-clang.nix b/pkgs/by-name/es/esp-idf/esp-clang.nix
> @@ -0,0 +1,24 @@
> +{
> +  autoPatchelfHook,
> +  fetchurl,
> +  lib,
> +  libxml2,
> +  libz,
> +  sourceInfo ?
> +    (builtins.fromJSON (builtins.readFile ./source-info.json)).tools.${stdenv.system}.esp-clang,

Can you use `lib.importJSON` here? Same for the other places.
