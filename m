From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init
Date: Tue, 28 May 2024 22:07:22 +0000
Message-ID: <268378.rc1617940980@nixpkgs.nixlore.dev>
In-Reply-To: <268378@nixpkgs.nixlore.dev>
References: <268378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378#discussion_r1617940980
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comfyui/fetch-model.nix b/pkgs/by-name/co/comfyui/fetch-model.nix
> @@ -0,0 +1,61 @@
> [...]
> +, bearer ? null
> +, bearerFile ? null
> +,  ...
> +}@args: let
> +  name = (lib.replaceStrings
> +    ["?" "&" ":" "/"]
> +    ["__questionmark__" "__ampersand__" "__colon__" "__slash__"]
> +    url

Note that this custom name will affect the `outputHash`. In particular, if you download the same safetensors file from two different URLs they'll end up in two different store paths
