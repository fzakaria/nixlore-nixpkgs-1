From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] remarshal_0_17: init at 0.17.1; pkgs.formats.yaml_1_1: rename from pkgs.formats.yaml
Date: Sat, 09 Nov 2024 16:18:51 +0000
Message-ID: <354687.rc1835443630@nixpkgs.nixlore.dev>
In-Reply-To: <354687.patch.29fbef9adbe8@nixpkgs.nixlore.dev>
References: <354687@nixpkgs.nixlore.dev> <354687.patch.29fbef9adbe8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354687#discussion_r1835443630
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -76,10 +76,11 @@ rec {
>  
>    };
>  
> -  yaml = {}: {
> +  yaml = lib.warn "`pkgs.formats.yaml` is deprecated in favor of explicitly versioned YAML formatters instead. Use `pkgs.formats.yaml_1_1` for YAML 1.1." yaml_1_1;

just an idea (maybe not a clever one):

have a default-parameter `format ? "1.1` in place and reuse the the existing handle? Then we do not need to rename all existing `formats.yaml`
