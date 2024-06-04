From: "LoganBarnett" <LoganBarnett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init
Date: Tue, 04 Jun 2024 02:03:52 +0000
Message-ID: <268378.rc1625237502@nixpkgs.nixlore.dev>
In-Reply-To: <268378.rc1617940980@nixpkgs.nixlore.dev>
References: <268378@nixpkgs.nixlore.dev> <268378.rc1617940980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378#discussion_r1625237502
X-GitHub-Login: LoganBarnett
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

Good catch!  Is there a general pattern established on how to get files named from `fetchurl`?  I've only found a function that was removed from `nixpkgs`, but I can't remember what it was at the moment.
