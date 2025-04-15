From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint-plugins: getPluginList helper
Date: Tue, 15 Apr 2025 09:58:30 +0000
Message-ID: <398815.rc2044149972@nixpkgs.nixlore.dev>
In-Reply-To: <398815.patch.0ae2e31243ce@nixpkgs.nixlore.dev>
References: <398815@nixpkgs.nixlore.dev> <398815.patch.0ae2e31243ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398815#discussion_r2044149972
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dp/dprint/plugins/update-plugins.py b/pkgs/by-name/dp/dprint/plugins/update-plugins.py
> @@ -28,25 +29,17 @@
> [...]
>  
>  
> -# get sri hash for a url, no unpack
> -def nix_prefetch_url(url, name, algo="sha256"):
> -    hash = (
> +# get sha256 hash for a url, no unpack
> +def prefetch_url(url: str) -> str:
> +    sha256 = (

instead of the sri hash using the sha256, because we need it to create the `/nix/store/.../plugin.wasm@sha256`
