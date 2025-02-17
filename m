From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opcua-commander: fix build on darwin
Date: Mon, 17 Feb 2025 14:43:38 +0000
Message-ID: <382748.rc1958353926@nixpkgs.nixlore.dev>
In-Reply-To: <382748.rc1958311936@nixpkgs.nixlore.dev>
References: <382748@nixpkgs.nixlore.dev> <382748.rc1958311936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382748#discussion_r1958353926
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opcua-commander/package.nix b/pkgs/by-name/op/opcua-commander/package.nix
> @@ -25,10 +26,23 @@ buildNpmPackage rec {
> [...]
> +          "esbuild"
> +        ]
> +        ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +          # Workaround for 'No loader is configured for ".node" files: node_modules/fsevents/fsevents.node'
> +          # esbuild issue is https://github.com/evanw/esbuild/issues/1051
> +          "--external:fsevents"
> +        ]
> +      );

It was the point where I lacked confidence in determining which function was better for this case.

If I understand that correctly, your suggestion requires some tweaks.

- `++` -> `+`
- Adding a space for arguments separator
- Indentation

So, I will commit the revised diff.
