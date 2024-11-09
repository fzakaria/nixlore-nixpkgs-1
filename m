From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] remarshal_0_17: init at 0.17.1; pkgs.formats.yaml_1_1: rename from pkgs.formats.yaml
Date: Sat, 09 Nov 2024 16:21:58 +0000
Message-ID: <354687.rc1835443983@nixpkgs.nixlore.dev>
In-Reply-To: <354687.rc1835443630@nixpkgs.nixlore.dev>
References: <354687@nixpkgs.nixlore.dev> <354687.rc1835443630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354687#discussion_r1835443983
X-GitHub-Login: mweinelt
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

If we had the module system, and I could specify an enum type, then maybe. But we don't so I think this makes the UX worse.
