From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] libpeas, libpeas2: Fix Python loader
Date: Sun, 17 Dec 2023 15:22:08 +0000
Message-ID: <273060.rc1429189184@nixpkgs.nixlore.dev>
In-Reply-To: <273060.patch.9d7136ff2abd@nixpkgs.nixlore.dev>
References: <273060@nixpkgs.nixlore.dev> <273060.patch.9d7136ff2abd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273060#discussion_r1429189184
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/mate/pluma/default.nix b/pkgs/desktops/mate/pluma/default.nix
> @@ -47,6 +48,11 @@ stdenv.mkDerivation rec {
>  
>    enableParallelBuilding = true;
>  
> +  postFixup = ''
> +    buildPythonPath ${python3.pkgs.six}

Nice catch :+1: . I still got lots of `Couldn't find foreign struct converter for 'cairo.Context'` though, last time I saw `Gtk.cairo_*` usages I just added `python3.pkgs.pycairo`, not sure if that applies here, but anyway I can at least enable the plugin now
