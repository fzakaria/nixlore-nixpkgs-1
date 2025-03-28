From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Haven: init at 1.0.5
Date: Fri, 28 Mar 2025 12:18:11 +0000
Message-ID: <383897.rc2018558222@nixpkgs.nixlore.dev>
In-Reply-To: <383897.patch.1bf74aee3ce2@nixpkgs.nixlore.dev>
References: <383897@nixpkgs.nixlore.dev> <383897.patch.1bf74aee3ce2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383897#discussion_r2018558222
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/haven.nix b/nixos/modules/services/web-apps/haven.nix
> @@ -0,0 +1,246 @@
> +{
> +  config,
> +  pkgs,
> +  lib,
> +  ...
> +}:
> +let
> +  defaultConfig = {

I think we could minify this file a lot (and save maintenance efforts) by passing the `.env.example` from the `haven` package through to here to consume it. Additional user configuration could then be added with a [`lib.generators.toINI`](https://noogle.dev/f/lib/generators/toINI) at the bottom of the file, which should shadow the definitions above.
