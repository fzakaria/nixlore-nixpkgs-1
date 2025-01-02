From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint-plugins: init
Date: Thu, 02 Jan 2025 01:22:07 +0000
Message-ID: <369415.rc1900491699@nixpkgs.nixlore.dev>
In-Reply-To: <369415.r2526960144@nixpkgs.nixlore.dev>
References: <369415@nixpkgs.nixlore.dev> <369415.r2526960144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369415#discussion_r1900491699
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dp/dprint/package.nix b/pkgs/by-name/dp/dprint/package.nix
> @@ -56,6 +57,7 @@ rustPlatform.buildRustPackage rec {
>      };
>  
>      updateScript = nix-update-script { };
> +    plugins = dprint-plugins;

https://github.com/NixOS/nixpkgs/pull/369415/files#r1899975891

Sorry, I don't understand how this `dprint.passthru.plugins` will work. :bow: 
When we inject the CLI in the plugin's check phase, does this not create a circular dependency?

If adding this does not check the schema compatibility, I suggest removing it until it can actually be used.
